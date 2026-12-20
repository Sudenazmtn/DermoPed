"""DermoPed envanteri: ZIP'lerin içini okur (görüntü çözmez), inventory.csv üretir.
Her satır = 1 görüntü (maskeler hariç). Sütunlar:
class, patient, subset (crops|challenging), file, zip_path, sex, age, quality_labels
"""
import zipfile, json, csv, sys
from pathlib import Path, PurePosixPath as P

SRC = Path(sys.argv[1])
OUT = SRC / "inventory.csv"
rows = []
for zp in sorted(SRC.glob("*.zip")):
    cls = zp.stem
    with zipfile.ZipFile(zp) as z:
        names = [i.filename for i in z.infolist() if not i.is_dir() and "__MACOSX" not in i.filename]
        meta, qual = {}, {}
        for n in names:
            p = P(n)
            if p.name == "metadata.json":
                meta[p.parts[1]] = json.loads(z.read(n))
            elif p.name == "quality_labels.json":
                d = json.loads(z.read(n))
                qual[(p.parts[1], p.parts[2])] = d.get("crops", {})
        for n in names:
            p = P(n)
            if p.suffix.lower() != ".png" or p.stem.endswith("_mask") or len(p.parts) < 4:
                continue
            patient, subset = p.parts[1], p.parts[2]
            if subset not in ("crops", "challenging"):
                continue
            m = meta.get(patient, {})
            q = qual.get((patient, subset), {}).get(p.name, {}).get("labels", [])
            rows.append([cls, patient, subset, p.name, n, m.get("sex", ""), m.get("access_age", ""), "|".join(q)])

with open(OUT, "w", newline="", encoding="utf-8") as f:
    w = csv.writer(f)
    w.writerow(["class", "patient", "subset", "file", "zip_path", "sex", "age", "quality_labels"])
    w.writerows(rows)
print("yazıldı:", OUT, "| satır:", len(rows))
