"""Dermi sınıflandırıcısı: DINOv2-base özellikleri + SVM.

- Omurga: timm `vit_base_patch14_dinov2.lvd142m` (Apache 2.0). Ağırlıklar (~350 MB) ilk
  çalıştırmada Hugging Face'ten iner ve `server/model/cache` klasöründe kalır.
- Sınıflandırma başlığı: `server/model/dermi_head.npz` (ml/app_model.py üretir): StandardScaler,
  PCA ve RBF çekirdekli SVM'in sayıları. SVM burada torch ile hesaplanır; böylece scikit-learn
  gerekmez ve ısı haritası için türev alınabilir.
"""
import os
import threading
from pathlib import Path

import numpy as np
import timm
import torch
from PIL import Image
from torchvision import transforms

BASE = Path(__file__).parent
BACKBONE = "vit_base_patch14_dinov2.lvd142m"
HEAD_PATH = Path(os.environ.get("DERMI_HEAD", BASE / "model" / "dermi_head.npz"))
CACHE_DIR = Path(os.environ.get("DERMI_CACHE", BASE / "model" / "cache"))
INPUT_SIZE = 224
GRID = INPUT_SIZE // 14     # 16x16 yama
CAM_BLOCKS = 6              # ısı haritasında kullanılan son blok sayısı
OUTLIER_NORM = 1.4          # bundan büyük normlu yama bozuk sayılır (ortancanın katı)
DEVICE = "cuda" if torch.cuda.is_available() else "cpu"

to_input = transforms.Compose([
    transforms.Resize(INPUT_SIZE),
    transforms.CenterCrop(INPUT_SIZE),
    transforms.ToTensor(),
    transforms.Normalize([0.485, 0.456, 0.406], [0.229, 0.224, 0.225]),
])


def load_backbone() -> torch.nn.Module:
    """DINOv2-base; konum gömmeleri 224 px için kenar yumuşatmasız bikübik küçültülür
    (SVM bu hesapla çıkarılan özelliklerle eğitildi, timm'in varsayılanı biraz farklıdır)."""
    net = timm.create_model(BACKBONE, pretrained=True, num_classes=0, cache_dir=CACHE_DIR)
    full = net.pos_embed.detach()
    side = int((full.shape[1] - 1) ** 0.5)
    patches = full[:, 1:].reshape(1, side, side, -1).permute(0, 3, 1, 2)
    patches = torch.nn.functional.interpolate(
        patches, size=(GRID, GRID), mode="bicubic", align_corners=False)
    net.set_input_size(INPUT_SIZE)
    net.pos_embed = torch.nn.Parameter(
        torch.cat([full[:, :1], patches.flatten(2).transpose(1, 2)], 1))
    for block in net.blocks:
        block.attn.fused_attn = False      # ısı haritası için dikkat değerleri gerekir
    return net.eval().requires_grad_(False).to(DEVICE)


class SvmHead:
    """scikit-learn SVC (one-vs-one) kararını torch ile yeniden hesaplar."""

    def __init__(self, path: Path = HEAD_PATH):
        z = np.load(path, allow_pickle=False)
        as_t = lambda k: torch.from_numpy(z[k].astype(np.float32)).to(DEVICE)  # noqa: E731
        self.classes = [str(c) for c in z["classes"]]
        self.mean, self.scale = as_t("mean"), as_t("scale")
        self.pca_mean, self.components = as_t("pca_mean"), as_t("components")
        self.sv, self.dual, self.intercept = as_t("sv"), as_t("dual"), as_t("intercept")
        self.gamma, self.temperature = float(z["gamma"]), float(z["temperature"])
        ends = np.cumsum(z["n_support"])
        self._ranges = list(zip(np.r_[0, ends[:-1]].tolist(), ends.tolist()))
        n = len(self.classes)
        self._pairs = [(i, j) for i in range(n) for j in range(i + 1, n)]

    def margins(self, feats: torch.Tensor) -> torch.Tensor:
        """Her sınıf çifti için SVM marjı: (n, 36). Pozitifse çiftin ilk sınıfı kazanır."""
        x = ((feats - self.mean) / self.scale - self.pca_mean) @ self.components.T
        k = torch.exp(-self.gamma * torch.cdist(x, self.sv) ** 2)
        out = []
        for p, (i, j) in enumerate(self._pairs):
            (i0, i1), (j0, j1) = self._ranges[i], self._ranges[j]
            out.append(k[:, i0:i1] @ self.dual[j - 1, i0:i1]
                       + k[:, j0:j1] @ self.dual[i, j0:j1] + self.intercept[p])
        return torch.stack(out, 1)

    def scores(self, margins: torch.Tensor, clip: bool = True) -> torch.Tensor:
        """Çift marjlarını (-1..1 arası kırpıp) sınıf puanına toplar."""
        m = margins.clamp(-1, 1) if clip else margins
        s = torch.zeros(len(m), len(self.classes), device=m.device)
        for p, (i, j) in enumerate(self._pairs):
            s[:, i] = s[:, i] + m[:, p]
            s[:, j] = s[:, j] - m[:, p]
        return s

    def probs(self, margins: torch.Tensor) -> torch.Tensor:
        """Sıcaklık ölçeklemeli olasılıklar (sıcaklık, test fold tahminleriyle ayarlandı)."""
        return torch.softmax(self.scores(margins) / self.temperature, 1)


class Classifier:
    def __init__(self):
        self.net, self.head = load_backbone(), SvmHead()
        self.classes = self.head.classes
        # Isı haritası ortak modele geçici hook takar; aynı anda gelen başka bir istek
        # o hook'lara karışmasın diye model tek seferde tek işte kullanılır.
        self._lock = threading.Lock()

    @torch.no_grad()
    def predict(self, squares: list[Image.Image]) -> np.ndarray:
        """Aynı lekenin fotoğrafları -> fotoğraf başına olasılıklar (n, 9)."""
        x = torch.stack([to_input(s) for s in squares]).to(DEVICE)
        with self._lock:
            return self.head.probs(self.head.margins(self.net(x))).cpu().numpy()

    def heatmap(self, square: Image.Image, class_index: int) -> np.ndarray:
        """Seçilen sınıf için dikkat x gradyan haritası (Chefer vd. 2021), 16x16, 0-1 arası."""
        with self._lock:
            return self._heatmap(square, class_index)

    def _heatmap(self, square: Image.Image, class_index: int) -> np.ndarray:
        attentions, norms, handles = [], [], []

        def keep(_module, _inputs, output):
            attentions.append(output if output.requires_grad else output.requires_grad_(True))
            return attentions[-1]

        for block in self.net.blocks[-CAM_BLOCKS:]:
            handles.append(block.attn.attn_drop.register_forward_hook(keep))
        handles.append(self.net.blocks[-1].register_forward_hook(
            lambda _m, _i, out: norms.append(out[0, 1:].detach().norm(dim=1))))
        try:
            with torch.enable_grad():
                feats = self.net(to_input(square)[None].to(DEVICE))
                score = self.head.scores(self.head.margins(feats), clip=False)[0, class_index]
                grads = torch.autograd.grad(score, attentions)
        finally:
            for h in handles:
                h.remove()
        relevance = torch.eye(GRID * GRID + 1, device=DEVICE)
        for att, grad in zip(attentions, grads):
            relevance = relevance + (att.detach() * grad).clamp(min=0).mean(1)[0] @ relevance
        return _clean(relevance[0, 1:].cpu().numpy(), norms[0].cpu().numpy())


def _clean(cam: np.ndarray, norms: np.ndarray) -> np.ndarray:
    """DINOv2'nin bilinen kusuru: birkaç zemin yaması aşırı büyük değer taşır ("Vision Transformers
    Need Registers", 2024). Bu yamalar komşularının ortancasıyla değiştirilir, sonra harita yumuşatılır."""
    cam, outlier = cam.reshape(GRID, GRID).copy(), (norms > OUTLIER_NORM * np.median(norms)).reshape(GRID, GRID)
    outlier[0, 0] = True       # sol üst köşe yaması her görüntüde bozuk
    source = cam.copy()
    for r, c in zip(*np.where(outlier)):
        window = np.s_[max(r - 1, 0):r + 2, max(c - 1, 0):c + 2]
        good = source[window][~outlier[window]]
        cam[r, c] = np.median(good) if good.size else np.median(source[~outlier])
    padded = np.pad(cam, 1, mode="edge")
    kernel = np.outer([1, 2, 1], [1, 2, 1]) / 16
    cam = sum(kernel[i, j] * padded[i:i + GRID, j:j + GRID] for i in range(3) for j in range(3))
    cam = cam - np.percentile(cam, 20)
    return np.clip(cam / max(cam.max(), 1e-9), 0, 1)
