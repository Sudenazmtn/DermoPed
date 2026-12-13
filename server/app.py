"""Dermi tahmin servisi.

POST /predict   (multipart, alan adı "file")  ->
{
  "top3": [{"class": "urticaria", "prob": 0.41}, ...],
  "quality": {"brightness_ok": true, "sharpness_ok": true, "contrast_ok": false},
  "heatmap_png_base64": "..."        # Grad-CAM, şeffaf RGBA PNG (fotoğrafla aynı en-boy oranı)
}
GET  /health

Model dosyası değiştirilebilir: server/model/model.pt (EfficientNet-B0 state_dict) ve
server/model/classes.json (sınıf sırası). Flutter tarafında hiçbir şey değişmez.
Bu bir tanı aracı değildir; araştırma/ödev amaçlı bir prototiptir.
"""
import base64
import io
import json
import os
from pathlib import Path

import numpy as np
import torch
import torch.nn as nn
import torch.nn.functional as F
from fastapi import FastAPI, File, HTTPException, Query, UploadFile
from PIL import Image, ImageOps
from torchvision import models, transforms

BASE = Path(__file__).parent
MODEL_PATH = Path(os.environ.get("DERMI_MODEL", BASE / "model" / "model.pt"))
CLASSES_PATH = Path(os.environ.get("DERMI_CLASSES", BASE / "model" / "classes.json"))
DEVICE = "cuda" if torch.cuda.is_available() else "cpu"
MAX_UPLOAD_BYTES = 12 * 1024 * 1024
MAX_SIDE = 1024          # çok büyük fotoğrafları küçült
HEATMAP_MAX_SIDE = 512   # cevabı küçük tut

# DermoPed kalite eşikleri (veri setindeki quality_labels.json; tüm hastalar için aynı değerler).
# Ölçümler 256x256 gri (Rec.601) görüntü üzerinde hesaplanır.
BLUR_MIN_LAPLACIAN_VAR = 7.440127830835991
CONTRAST_MIN_RMS = 6.435785652602053
LUMINANCE_MIN = 73.23335266113281
LUMINANCE_MAX = 136.9997100830078

_NORM = transforms.Normalize([0.485, 0.456, 0.406], [0.229, 0.224, 0.225])
_TO_TENSOR = transforms.Compose([transforms.Resize(224), transforms.ToTensor(), _NORM])

app = FastAPI(title="Dermi model servisi")
_state: dict = {}


def load_model():
    classes = json.loads(CLASSES_PATH.read_text(encoding="utf-8"))
    net = models.efficientnet_b0(weights=None)
    net.classifier[1] = nn.Linear(1280, len(classes))
    net.load_state_dict(torch.load(MODEL_PATH, map_location="cpu"))
    return net.to(DEVICE).eval(), classes


@app.on_event("startup")
def _startup():
    net, classes = load_model()
    _state["net"], _state["classes"] = net, classes


@app.get("/health")
def health():
    return {"status": "ok", "device": DEVICE, "classes": _state.get("classes"), "model": MODEL_PATH.name}


def _laplacian_var(g: np.ndarray) -> float:
    p = np.pad(g, 1, mode="reflect")
    lap = p[:-2, 1:-1] + p[2:, 1:-1] + p[1:-1, :-2] + p[1:-1, 2:] - 4 * g
    return float(lap.var())


def quality_report(square: Image.Image) -> dict:
    a = np.asarray(square.resize((256, 256), Image.LANCZOS), dtype=np.float64)
    g = a @ np.array([0.299, 0.587, 0.114])
    lum, lap_var, rms = float(g.mean()), _laplacian_var(g), float(g.std())
    return {
        "brightness_ok": bool(LUMINANCE_MIN <= lum <= LUMINANCE_MAX),
        "sharpness_ok": bool(lap_var >= BLUR_MIN_LAPLACIAN_VAR),
        "contrast_ok": bool(rms >= CONTRAST_MIN_RMS),
    }


def _jet(v: np.ndarray) -> np.ndarray:
    r = np.clip(1.5 - np.abs(4 * v - 3), 0, 1)
    g = np.clip(1.5 - np.abs(4 * v - 2), 0, 1)
    b = np.clip(1.5 - np.abs(4 * v - 1), 0, 1)
    return np.stack([r, g, b], -1)


def predict_with_cam(net: nn.Module, x: torch.Tensor, want_cam: bool):
    """Tek ileri geçiş: olasılıklar (+ en olası sınıf için Grad-CAM, 7x7)."""
    if not want_cam:
        with torch.no_grad():
            return torch.softmax(net(x), 1)[0].cpu().numpy(), None
    with torch.enable_grad():
        feats = net.features(x)
        feats.retain_grad()
        logits = net.classifier(net.avgpool(feats).flatten(1))
        probs = torch.softmax(logits, 1)[0]
        net.zero_grad()
        logits[0, int(probs.argmax())].backward()
        weights = feats.grad.mean((2, 3), keepdim=True)
        cam = torch.relu((weights * feats).sum(1))[0].detach()
    return probs.detach().cpu().numpy(), cam.cpu().numpy()


def heatmap_png_b64(cam: np.ndarray, full_size: tuple, box: tuple) -> str:
    """CAM'i orijinal fotoğraf boyutunda şeffaf bir tuvale, analiz edilen kare bölgeye yerleştirir."""
    w, h = full_size
    left, top, side = box
    cam = cam / cam.max() if cam.max() > 0 else cam
    big = F.interpolate(torch.from_numpy(cam)[None, None].float(), size=(side, side),
                        mode="bilinear", align_corners=False)[0, 0].numpy()
    big = np.clip(big, 0, 1)
    rgba = np.zeros((h, w, 4), dtype=np.uint8)
    rgba[top:top + side, left:left + side, :3] = (_jet(big) * 255).astype(np.uint8)
    rgba[top:top + side, left:left + side, 3] = (np.clip(big * 1.5, 0, 1) * 255).astype(np.uint8)
    img = Image.fromarray(rgba, "RGBA")
    scale = HEATMAP_MAX_SIDE / max(w, h)
    if scale < 1:
        img = img.resize((round(w * scale), round(h * scale)), Image.LANCZOS)
    buf = io.BytesIO()
    img.save(buf, format="PNG")
    return base64.b64encode(buf.getvalue()).decode("ascii")


@app.post("/predict")
async def predict(file: UploadFile = File(...), heatmap: bool = Query(True)):
    data = await file.read()
    if not data or len(data) > MAX_UPLOAD_BYTES:
        raise HTTPException(400, "Dosya boş ya da çok büyük")
    try:
        img = ImageOps.exif_transpose(Image.open(io.BytesIO(data))).convert("RGB")
    except Exception:
        raise HTTPException(400, "Geçerli bir görüntü değil")
    if max(img.size) > MAX_SIDE:
        s = MAX_SIDE / max(img.size)
        img = img.resize((round(img.width * s), round(img.height * s)), Image.LANCZOS)

    w, h = img.size
    side = min(w, h)
    left, top = (w - side) // 2, (h - side) // 2
    square = img.crop((left, top, left + side, top + side))   # eğitim yamaları kare; merkez kareyi analiz et

    x = _TO_TENSOR(square)[None].to(DEVICE)
    probs, cam = predict_with_cam(_state["net"], x, heatmap)
    order = np.argsort(-probs)[:3]
    out = {
        "top3": [{"class": _state["classes"][i], "prob": round(float(probs[i]), 4)} for i in order],
        "quality": quality_report(square),
    }
    if cam is not None:
        out["heatmap_png_base64"] = heatmap_png_b64(cam, (w, h), (left, top, side))
    return out
