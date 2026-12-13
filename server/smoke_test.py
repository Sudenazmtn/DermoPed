"""Servisin sözleşmesini uçtan uca dener (sunucu başlatmadan).

Kullanım:
    pip install httpx
    python smoke_test.py                 # yapay bir test fotoğrafı üretir
    python smoke_test.py foto.jpg        # kendi fotoğrafınla

Gerçek model yoksa (model/model.pt) geçici, rastgele ağırlıklı bir model kurar; bu durumda
tahminlerin anlamı YOKTUR, yalnızca API sözleşmesi ve Grad-CAM hattı doğrulanır.
"""
import base64
import io
import os
import sys
import tempfile
from pathlib import Path

import numpy as np
import torch
from PIL import Image

HERE = Path(__file__).parent
if not (HERE / "model" / "model.pt").exists() and "DERMI_MODEL" not in os.environ:
    from torchvision import models
    import torch.nn as nn
    net = models.efficientnet_b0(weights=None)
    net.classifier[1] = nn.Linear(1280, 9)
    tmp = Path(tempfile.mkdtemp()) / "dummy.pt"
    torch.save(net.state_dict(), tmp)
    os.environ["DERMI_MODEL"] = str(tmp)
    print("UYARI: gerçek model yok, rastgele ağırlıklı geçici model kullanılıyor.\n")

sys.path.insert(0, str(HERE))
from fastapi.testclient import TestClient  # noqa: E402
import app as service  # noqa: E402

if len(sys.argv) > 1:
    data = Path(sys.argv[1]).read_bytes()
else:
    rng = np.random.default_rng(0)
    a = np.full((600, 800, 3), (170, 120, 100), np.uint8) + rng.integers(0, 12, (600, 800, 3), dtype=np.uint8)
    yy, xx = np.mgrid[:600, :800]
    a[((yy - 300) ** 2 + (xx - 400) ** 2) < 60 ** 2] = (200, 60, 60)
    buf = io.BytesIO(); Image.fromarray(a).save(buf, "JPEG", quality=90); data = buf.getvalue()

with TestClient(service.app) as client:
    r = client.get("/health"); print("health:", r.status_code, r.json())
    assert r.status_code == 200

    r = client.post("/predict", files={"file": ("scan.jpg", data, "image/jpeg")})
    assert r.status_code == 200, r.text
    j = r.json()
    print("top3:", j["top3"])
    print("quality:", j["quality"])
    assert len(j["top3"]) == 3 and all({"class", "prob"} <= set(e) for e in j["top3"])
    assert set(j["quality"]) == {"brightness_ok", "sharpness_ok", "contrast_ok"}
    assert all(isinstance(v, bool) for v in j["quality"].values())
    assert abs(sum(e["prob"] for e in j["top3"])) <= 1.0001

    hm = Image.open(io.BytesIO(base64.b64decode(j["heatmap_png_base64"])))
    src = Image.open(io.BytesIO(data))
    print("heatmap:", hm.mode, hm.size, "| kaynak:", src.size)
    assert hm.mode == "RGBA"
    assert abs(hm.size[0] / hm.size[1] - src.size[0] / src.size[1]) < 0.02, "en-boy oranı korunmalı"

    r2 = client.post("/predict?heatmap=false", files={"file": ("scan.jpg", data, "image/jpeg")})
    assert r2.status_code == 200 and "heatmap_png_base64" not in r2.json()
    print("heatmap=false: ok")

    bad = client.post("/predict", files={"file": ("x.jpg", b"bu bir resim degil", "image/jpeg")})
    assert bad.status_code == 400, bad.status_code
    print("geçersiz dosya -> 400: ok")
print("\nTÜM KONTROLLER GEÇTİ")
