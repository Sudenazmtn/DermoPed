"""dermo_crops/ altındaki tüm JPEG'leri açıp doğrular; bozuk olanları ZIP'ten yeniden üretir."""
import csv, sys, zipfile, io
from multiprocessing import Pool
from pathlib import Path, PurePosixPath as P
from PIL import Image

root = Path(sys.argv[1]); out = root / "dermo_crops"
def check(p):
    try:
        with Image.open(p) as im:
            im.load()
            return None if im.size == (256, 256) else str(p)
    except Exception:
        return str(p)

if __name__ == "__main__":
    only = sys.argv[2]
    files = sorted((out / only).glob("*.jpg"))
    with Pool(1) as pool:
        bad = [b for b in pool.map(check, files, chunksize=200) if b]
    print(only, "kontrol edilen:", len(files), "| bozuk:", len(bad), flush=True)
    if bad:
        badset = {Path(b).relative_to(out).as_posix() for b in bad}
        inv = [r for r in csv.DictReader(open(root / "inventory.csv", encoding="utf-8")) if r["subset"] == "crops"]
        zips = {}
        for r in inv:
            rel = f'{r["class"]}/{r["patient"]}__{P(r["file"]).stem}.jpg'
            if rel in badset:
                z = zips.setdefault(r["class"], zipfile.ZipFile(root / f'{r["class"]}.zip'))
                Image.open(io.BytesIO(z.read(r["zip_path"]))).convert("RGB").save(out / rel, quality=95)
                print("yeniden üretildi:", rel, flush=True)
