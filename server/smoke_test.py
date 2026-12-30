"""Servisin sözleşmesini gerçek modelle uçtan uca dener (sunucu başlatmadan).

Kullanım:
    pip install httpx
    python smoke_test.py                      # yapay bir test fotoğrafı üretir (tahminin anlamı yoktur)
    python smoke_test.py foto1.jpg foto2.jpg  # aynı lekenin 1-5 fotoğrafı
"""
import base64
import io
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

import numpy as np
from fastapi.testclient import TestClient
from PIL import Image

import app as service

if len(sys.argv) > 1:
    photos = [Path(a).read_bytes() for a in sys.argv[1:]]
else:
    rng = np.random.default_rng(0)
    a = np.full((600, 800, 3), (170, 120, 100), np.uint8) + rng.integers(0, 12, (600, 800, 3), dtype=np.uint8)
    yy, xx = np.mgrid[:600, :800]
    a[((yy - 300) ** 2 + (xx - 400) ** 2) < 60 ** 2] = (200, 60, 60)
    buf = io.BytesIO(); Image.fromarray(a).save(buf, "JPEG", quality=90); photos = [buf.getvalue()]
data = photos[0]

with TestClient(service.app) as client:
    r = client.get("/health"); print("health:", r.status_code, r.json())
    assert r.status_code == 200

    r = client.post("/predict", files=[("file", ("scan.jpg", p, "image/jpeg")) for p in photos])
    assert r.status_code == 200, r.text
    j = r.json()
    print("top3:", j["top3"])
    print("uncertain:", j["uncertain"], "| photo_count:", j["photo_count"])
    print("quality:", j["quality"])
    assert j["photo_count"] == len(photos) and isinstance(j["uncertain"], bool)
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

    many = client.post("/predict", files=[("file", ("x.jpg", data, "image/jpeg"))] * (service.MAX_PHOTOS + 1))
    assert many.status_code == 400, many.status_code
    print("çok fazla fotoğraf -> 400: ok")

    with ThreadPoolExecutor(4) as pool:
        same = list(pool.map(
            lambda _: client.post("/predict", files={"file": ("scan.jpg", data, "image/jpeg")}), range(4)))
    assert [s.status_code for s in same] == [200] * 4, [s.status_code for s in same]
    print("aynı anda 4 istek: ok")
print("\nTÜM KONTROLLER GEÇTİ")
