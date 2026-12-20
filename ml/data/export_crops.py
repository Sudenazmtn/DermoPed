"""Sadece 'crops' görüntülerini JPEG (q95) olarak dışa aktarır + manifest.csv (fold bilgisiyle) üretir."""
import csv, sys, zipfile, io
from pathlib import Path, PurePosixPath as P
from PIL import Image

root = Path(sys.argv[1]); out = root / "dermo_crops"; out.mkdir(exist_ok=True)
fold = {(r["class"], r["patient"]): int(r["fold"]) for r in csv.DictReader(open(root / "splits.csv", encoding="utf-8"))}
classes = sorted({c for c, _ in fold}); cid = {c: i for i, c in enumerate(classes)}
inv = [r for r in csv.DictReader(open(root / "inventory.csv", encoding="utf-8")) if r["subset"] == "crops"]
only = sys.argv[2] if len(sys.argv) > 2 else None
by_zip = {}
for r in inv: by_zip.setdefault(r["class"], []).append(r)

man, done = [], 0
for cls, items in sorted(by_zip.items()):
    if only and cls != only: continue
    (out / cls).mkdir(exist_ok=True)
    with zipfile.ZipFile(root / f"{cls}.zip") as z:
        for r in items:
            name = f'{r["patient"]}__{P(r["file"]).stem}.jpg'
            dst = out / cls / name
            if not dst.exists():
                img = Image.open(io.BytesIO(z.read(r["zip_path"]))).convert("RGB")
                img.save(dst, quality=95)
            man.append([f"{cls}/{name}", cls, cid[cls], r["patient"], fold[(cls, r["patient"])], r["sex"], r["age"]])
            done += 1
            if done % 2000 == 0: print("işlenen:", done, flush=True)
if only: sys.exit(0)
with open(out / "manifest.csv", "w", newline="", encoding="utf-8") as f:
    w = csv.writer(f); w.writerow(["path", "class", "label", "patient", "fold", "sex", "age"]); w.writerows(man)
print("BİTTİ:", done, "görüntü;", "sınıflar:", cid, flush=True)
