"""Dermi tahmin servisi.

POST /predict   (multipart; "file" alanı 1-5 kez: aynı lekenin fotoğrafları)  ->
{
  "top3": [{"class": "urticaria", "prob": 0.41}, ...],   # fotoğrafların ortalaması
  "uncertain": false,                # en yüksek olasılık UNCERTAIN_BELOW'un altındaysa true
  "photo_count": 3,
  "quality": {"brightness_ok": true, "sharpness_ok": true, "contrast_ok": false},   # hepsi uygunsa true
  "heatmap_png_base64": "..."        # ilk fotoğraf için ısı haritası, şeffaf RGBA PNG (aynı en-boy oranı)
}
GET  /health

Model: DINOv2-base özellikleri + SVM (classifier.py, model/dermi_head.npz).
Bu bir tanı aracı değildir; araştırma/ödev amaçlı bir prototiptir.
"""
import base64
import io
from contextlib import asynccontextmanager

import numpy as np
import torch
import torch.nn.functional as F
from fastapi import FastAPI, File, HTTPException, Query, UploadFile
from fastapi.concurrency import run_in_threadpool
from fastapi.middleware.cors import CORSMiddleware
from PIL import Image, ImageOps

from classifier import BACKBONE, DEVICE, Classifier

MAX_PHOTOS = 5
MAX_UPLOAD_BYTES = 12 * 1024 * 1024
MAX_SIDE = 1024          # çok büyük fotoğrafları küçült
HEATMAP_MAX_SIDE = 512   # cevabı küçük tut

# En yüksek olasılık bunun altındaysa sonuç "emin değil" sayılır. 3 fotoğraflı testte (229 hasta):
# üstünde doğruluk %70, altında %41 (ml/results/app_model_by_photo_count.csv).
UNCERTAIN_BELOW = 0.40

# Kalite sınırları: eğitimde kullanılan kırpıntıların %1 - %99 aralığı (8.000 örnek). Dışındaki
# fotoğraf, modelin hiç görmediği kadar karanlık / parlak / bulanık / soluk demektir.
# Ölçümler 256x256 gri (Rec.601) görüntü üzerinde hesaplanır.
BLUR_MIN_LAPLACIAN_VAR = 4.7
CONTRAST_MIN_RMS = 5.3
LUMINANCE_MIN = 57.0
LUMINANCE_MAX = 162.0

_state: dict = {}


@asynccontextmanager
async def _lifespan(_app: FastAPI):
    _state["model"] = Classifier()
    yield
    _state.clear()


app = FastAPI(title="Dermi model servisi", lifespan=_lifespan)
# Uygulama Chrome'da çalışırken tarayıcı başka porttaki sunucuya izin ister.
# Yalnızca bu bilgisayardaki adreslere izin verilir.
app.add_middleware(
    CORSMiddleware,
    allow_origin_regex=r"http://(localhost|127\.0\.0\.1)(:\d+)?",
    allow_methods=["GET", "POST"],
    allow_headers=["*"],
)

@app.get("/health")
def health():
    return {"status": "ok", "device": DEVICE, "classes": _state["model"].classes, "model": BACKBONE}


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


def heatmap_png_b64(cam: np.ndarray, full_size: tuple, box: tuple) -> str:
    """Haritayı orijinal fotoğraf boyutunda şeffaf bir tuvale, analiz edilen kare bölgeye yerleştirir."""
    w, h = full_size
    left, top, side = box
    big = F.interpolate(torch.from_numpy(cam)[None, None].float(), size=(side, side),
                        mode="bicubic", align_corners=False)[0, 0].numpy()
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


def read_photo(data: bytes) -> Image.Image:
    if not data or len(data) > MAX_UPLOAD_BYTES:
        raise HTTPException(400, "Dosya boş ya da çok büyük")
    try:
        img = ImageOps.exif_transpose(Image.open(io.BytesIO(data))).convert("RGB")
    except Exception as e:
        raise HTTPException(400, "Geçerli bir görüntü değil") from e
    if max(img.size) > MAX_SIDE:
        s = MAX_SIDE / max(img.size)
        img = img.resize((round(img.width * s), round(img.height * s)), Image.LANCZOS)
    return img


def center_box(img: Image.Image) -> tuple:
    """Eğitim yamaları kare; fotoğrafın merkez karesi analiz edilir: (sol, üst, kenar)."""
    side = min(img.size)
    return (img.width - side) // 2, (img.height - side) // 2, side


def analyze(photos: list[bytes], heatmap: bool) -> dict:
    model: Classifier = _state["model"]
    images = [read_photo(p) for p in photos]
    boxes = [center_box(i) for i in images]
    squares = [i.crop((x, y, x + s, y + s)) for i, (x, y, s) in zip(images, boxes)]

    probs = model.predict(squares).mean(0)
    order = np.argsort(-probs)[:3]
    reports = [quality_report(s) for s in squares]
    out = {
        "top3": [{"class": model.classes[i], "prob": round(float(probs[i]), 4)} for i in order],
        "uncertain": bool(probs[order[0]] < UNCERTAIN_BELOW),
        "photo_count": len(images),
        "quality": {k: all(r[k] for r in reports) for k in reports[0]},
    }
    if heatmap:
        cam = model.heatmap(squares[0], int(order[0]))
        out["heatmap_png_base64"] = heatmap_png_b64(cam, images[0].size, boxes[0])
    return out


@app.post("/predict")
async def predict(file: list[UploadFile] = File(...), heatmap: bool = Query(True)):
    if len(file) > MAX_PHOTOS:
        raise HTTPException(400, f"En fazla {MAX_PHOTOS} fotoğraf gönderilebilir")
    photos = [await f.read() for f in file]
    return await run_in_threadpool(analyze, photos, heatmap)
