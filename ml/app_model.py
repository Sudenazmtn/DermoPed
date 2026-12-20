"""The model used in the app: DINOv2-base features + SVM.

Usage (needs the crops from ml/data/export_crops.py; pip install -r server/requirements.txt scikit-learn):
    python ml/app_model.py features <CROPS_DIR> <WORK_DIR>   # about 0.2 s per image on CPU
    python ml/app_model.py evaluate <WORK_DIR>               # 3-fold test, writes ml/results/app_model_*.csv
    python ml/app_model.py train <WORK_DIR>                  # writes server/model/dermi_head.npz

<CROPS_DIR> holds manifest.csv and the class folders. At most 200 crops per patient are used.
All crops of one patient stay in one fold. DEMO_PATIENTS are never used to train the app model,
so the demo photos are new to it.
"""
import csv
import json
import sys
from itertools import combinations
from pathlib import Path

import numpy as np

ROOT = Path(__file__).resolve().parent
SERVER = ROOT.parent / "server"
RESULTS = ROOT / "results"
CLASSES = json.loads((SERVER / "model" / "classes.json").read_text(encoding="utf-8"))
PAIRS = list(combinations(range(len(CLASSES)), 2))
MAX_PER_PATIENT, SEED = 200, 42
PCA_SIZE, SVM_C = 256, 10
PHOTO_COUNTS, REPEATS = (1, 2, 3, 5), 200
UNCERTAIN_BELOW = 0.40      # same value as server/app.py
DEMO_PATIENTS = ["patient9", "patient10", "patient106", "patient143", "patient196"]


def features(crops: Path, work: Path):
    import pandas as pd
    import torch
    from PIL import Image
    sys.path.insert(0, str(SERVER))
    from classifier import DEVICE, load_backbone, to_input

    table = pd.read_csv(crops / "manifest.csv").sample(frac=1, random_state=SEED)
    table = table.groupby("patient").head(MAX_PER_PATIENT).reset_index(drop=True)
    net, out = load_backbone(), []
    with torch.inference_mode():
        for start in range(0, len(table), 32):
            paths = table["path"][start:start + 32]
            batch = [to_input(Image.open(crops / p).convert("RGB")) for p in paths]
            out.append(net(torch.stack(batch).to(DEVICE)).cpu().numpy())
            print(f"\r{start + len(paths)}/{len(table)}", end="", flush=True)
    work.mkdir(parents=True, exist_ok=True)
    np.save(work / "features.npy", np.concatenate(out).astype("float32"))
    table.to_csv(work / "table.csv", index=False)


def load(work: Path):
    with open(work / "table.csv", encoding="utf-8") as f:
        rows = list(csv.DictReader(f))
    col = lambda k, t: np.array([t(r[k]) for r in rows])  # noqa: E731
    return np.load(work / "features.npy"), col("label", int), col("fold", int), col("patient", str)


def fit(x, y):
    from sklearn.decomposition import PCA
    from sklearn.preprocessing import StandardScaler
    from sklearn.svm import SVC
    scaler = StandardScaler().fit(x)
    z = scaler.transform(x)
    pca = PCA(PCA_SIZE, random_state=SEED).fit(z)
    svm = SVC(C=SVM_C, class_weight="balanced", cache_size=1500, decision_function_shape="ovo")
    return scaler, pca, svm.fit(pca.transform(z), y)


def class_scores(margins):
    """Sum of the pairwise SVM margins (clipped to -1..1) for each class; see server/classifier.py."""
    m, s = np.clip(margins, -1, 1), np.zeros((len(margins), len(CLASSES)))
    for p, (i, j) in enumerate(PAIRS):
        s[:, i] += m[:, p]
        s[:, j] -= m[:, p]
    return s


def softmax(a):
    e = np.exp(a - a.max(1, keepdims=True))
    return e / e.sum(1, keepdims=True)


def fit_temperature(scores, y, patient):
    """One number that makes the percentages honest; every patient has the same weight."""
    names, inverse, counts = np.unique(patient, return_inverse=True, return_counts=True)
    w = 1 / counts[inverse] / len(names)
    grid = np.arange(0.5, 8, 0.02)
    loss = [-(w * np.log(softmax(scores / t)[np.arange(len(y)), y] + 1e-12)).sum() for t in grid]
    return float(grid[int(np.argmin(loss))])


def out_of_fold(x, y, fold):
    scores = np.zeros((len(y), len(CLASSES)))
    for f in np.unique(fold):
        test = fold == f
        scaler, pca, svm = fit(x[~test], y[~test])
        scores[test] = class_scores(svm.decision_function(pca.transform(scaler.transform(x[test]))))
        print(f"fold {f} done", flush=True)
    return scores


def macro_f1(true, pred):
    out = []
    for c in range(len(CLASSES)):
        tp = ((true == c) & (pred == c)).sum()
        total = (true == c).sum() + (pred == c).sum()
        out.append(2 * tp / total if total else 0)
    return float(np.mean(out))


def write(name, header, rows):
    with open(RESULTS / name, "w", newline="", encoding="utf-8") as f:
        csv.writer(f).writerows([header, *rows])


def evaluate(work: Path):
    x, y, fold, patient = load(work)
    scores = out_of_fold(x, y, fold)
    np.save(work / "oof_scores.npy", scores)
    temperature = fit_temperature(scores, y, patient)
    probs, pred = softmax(scores / temperature), scores.argmax(1)

    # 1) Crop level, like Table 3 of the paper
    per_fold = []
    for f in np.unique(fold):
        t = fold == f
        per_fold.append((int(f), (y[t] == pred[t]).mean(), macro_f1(y[t], pred[t])))
        cm = np.zeros((len(CLASSES), len(CLASSES)), int)
        np.add.at(cm, (y[t], pred[t]), 1)
        with open(RESULTS / "confusion" / f"app_model_fold{f}.csv", "w", newline="", encoding="utf-8") as out:
            csv.writer(out).writerows([["", *CLASSES], *[[c, *r] for c, r in zip(CLASSES, cm)]])
    write("app_model_folds.csv", ["fold", "accuracy", "macro_f1"],
          [(a, f"{b:.4f}", f"{c:.4f}") for a, b, c in per_fold])
    print("crop level: accuracy %.3f, macro F1 %.3f" % tuple(np.mean([r[1:] for r in per_fold], 0)))

    # 2) Patient level with 1, 2, 3, 5 random photos of the patient (200 random draws), or all crops
    groups = [np.where(patient == p)[0] for p in np.unique(patient)]
    true = np.array([y[g[0]] for g in groups])
    rng, rows = np.random.default_rng(SEED), []
    for k in (*PHOTO_COUNTS, "all"):
        acc, f1, top3, conf, right = [], [], [], [], []
        for _ in range(1 if k == "all" else REPEATS):
            p = np.stack([probs[g if k == "all" else rng.choice(g, min(k, len(g)), replace=False)].mean(0)
                          for g in groups])
            best = p.argmax(1)
            acc.append((best == true).mean())
            f1.append(macro_f1(true, best))
            top3.append((np.argsort(-p, 1)[:, :3] == true[:, None]).any(1).mean())
            conf.append(p.max(1))
            right.append(best == true)
        conf, right = np.concatenate(conf), np.concatenate(right)
        sure = conf >= UNCERTAIN_BELOW
        rows.append([k, *(f"{v:.3f}" for v in (np.mean(acc), np.mean(f1), np.mean(top3), conf.mean(),
                                               sure.mean(), right[sure].mean(), right[~sure].mean()))])
        print(rows[-1])
    write("app_model_by_photo_count.csv", ["photos", "accuracy", "macro_f1", "top3_accuracy", "mean_confidence",
                                           "share_confident", "accuracy_confident", "accuracy_not_sure"], rows)
    majority = np.bincount(true, minlength=len(CLASSES))
    print(f"baseline: always the largest class {majority.max() / len(true):.3f}, "
          f"always the three largest classes {np.sort(majority)[-3:].sum() / len(true):.3f}")


def train(work: Path):
    x, y, fold, patient = load(work)
    temperature = fit_temperature(np.load(work / "oof_scores.npy"), y, patient)
    keep = ~np.isin(patient, DEMO_PATIENTS)
    scaler, pca, svm = fit(x[keep], y[keep])
    half = lambda a: np.asarray(a, np.float16)  # noqa: E731
    path = SERVER / "model" / "dermi_head.npz"
    np.savez_compressed(
        path, classes=np.array(CLASSES), mean=np.float32(scaler.mean_), scale=np.float32(scaler.scale_),
        pca_mean=np.float32(pca.mean_), components=np.float32(pca.components_),
        sv=half(svm.support_vectors_), dual=np.float32(svm.dual_coef_), intercept=np.float32(svm.intercept_),
        n_support=svm.n_support_, gamma=svm._gamma, temperature=temperature)
    print(f"{path.name}: {path.stat().st_size / 1e6:.1f} MB, {keep.sum()} crops, "
          f"{len(np.unique(patient[keep]))} patients, temperature {temperature:.2f}")


if __name__ == "__main__":
    if len(sys.argv) < 3 or sys.argv[1] not in ("features", "evaluate", "train"):
        sys.exit(__doc__)
    {"features": features, "evaluate": evaluate, "train": train}[sys.argv[1]](*map(Path, sys.argv[2:]))
