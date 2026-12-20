"""dermo_crops/ -> upload/dermo_<sınıf>_<n>.zip (≈2500 dosya/parça, sıkıştırmasız). Kesilirse tekrar çalıştırılabilir."""
import sys, zipfile
from multiprocessing import Pool
from pathlib import Path
root = Path(sys.argv[1]); src = root / "dermo_crops"; dst = root / "upload"; dst.mkdir(exist_ok=True)
N = 2500
def build(job):
    cls, i, names = job
    zp = dst / f"dermo_{cls}_{i:02d}.zip"
    try:
        if zp.exists() and zipfile.is_zipfile(zp) and len(zipfile.ZipFile(zp).namelist()) == len(names):
            return f"{zp.name} (zaten tamam)"
    except Exception: pass
    with zipfile.ZipFile(zp, "w", zipfile.ZIP_STORED) as z:
        for n in names: z.write(src / cls / n, f"{cls}/{n}")
    return f"{zp.name} {len(names)} dosya"
if __name__ == "__main__":
    jobs = []
    for d in sorted(p for p in src.iterdir() if p.is_dir()):
        names = sorted(f.name for f in d.glob("*.jpg"))
        jobs += [(d.name, k // N, names[k:k + N]) for k in range(0, len(names), N)]
    print("parça sayısı:", len(jobs), flush=True)
    with Pool(4) as p:
        for r in p.imap_unordered(build, jobs): print(r, flush=True)
