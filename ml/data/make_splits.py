"""Hasta bazlı, sınıf-stratifiyeli K-fold bölme (bağımlılıksız). Çıktı: splits.csv (hasta düzeyinde).
Bir hastanın TÜM görüntüleri (crops + challenging) aynı fold'da kalır -> veri sızıntısı yok.
Kullanım: python make_splits.py <klasör> [K=3] [seed=42]
"""
import csv, sys, random, collections
from pathlib import Path

root = Path(sys.argv[1]); K = int(sys.argv[2]) if len(sys.argv) > 2 else 3
seed = int(sys.argv[3]) if len(sys.argv) > 3 else 42
rows = list(csv.DictReader(open(root / "inventory.csv", encoding="utf-8")))

cnt = collections.defaultdict(lambda: [0, 0])          # (sınıf, hasta) -> [crops, challenging]
for r in rows:
    cnt[(r["class"], r["patient"])][0 if r["subset"] == "crops" else 1] += 1

rng = random.Random(seed)
fold_total = [0] * K                                    # fold başına toplam crops (genel denge)
assign = {}
for cls in sorted({c for c, _ in cnt}):
    pats = [p for c, p in cnt if c == cls]
    rng.shuffle(pats)
    pats.sort(key=lambda p: -cnt[(cls, p)][0])           # büyük hastalar önce
    fold_cls = [[0, 0] for _ in range(K)]                # [hasta sayısı, crops] bu sınıf için
    # önce her fold'a en az 1 hasta (sınıf her fold'da test'te yer alsın)
    for i, p in enumerate(pats):
        if i < K:
            f = min((k for k in range(K) if fold_cls[k][0] == 0), key=lambda k: fold_total[k])
        else:
            f = min(range(K), key=lambda k: (fold_cls[k][1], fold_total[k]))
        assign[(cls, p)] = f
        fold_cls[f][0] += 1; fold_cls[f][1] += cnt[(cls, p)][0]; fold_total[f] += cnt[(cls, p)][0]

with open(root / "splits.csv", "w", newline="", encoding="utf-8") as f:
    w = csv.writer(f); w.writerow(["class", "patient", "fold", "n_crops", "n_challenging"])
    for (c, p), k in sorted(assign.items()):
        w.writerow([c, p, k, *cnt[(c, p)]])

print(f"K={K} seed={seed}\nfold başına (hasta / crops):")
tab = collections.defaultdict(lambda: [[0, 0] for _ in range(K)])
for (c, p), k in assign.items():
    tab[c][k][0] += 1; tab[c][k][1] += cnt[(c, p)][0]
print(f'{"sınıf":36}' + "".join(f'{"fold"+str(k):>14}' for k in range(K)))
for c in sorted(tab):
    print(f'{c:36}' + "".join(f'{h:>6}/{n:<7}' for h, n in tab[c]))
assert all(h > 0 for c in tab for h, _ in tab[c]), "bir sınıf bir fold'da yok!"
print("OK: her sınıf her fold'da var; hasta çakışması yok:", len(assign) == len({k for k in assign}))
