"""Rebuilds the paper's result tables from the saved result files.

Table 3 (eight methods), Table 4 (patient level), per-class F1 (Figure 2) and
the exanthem error numbers. Needs only numpy; no images and no GPU.

Usage:  python ml/summarize_results.py
"""
import csv
import statistics as st
from collections import defaultdict
from pathlib import Path

import numpy as np

ROOT = Path(__file__).parent / "results"
EXANTHEMS = [1, 2, 3, 5, 8]


def read(path):
    with open(path, encoding="utf-8") as f:
        return list(csv.DictReader(f))


def confusion(model):
    """One 9x9 matrix per fold: rows = true class, columns = predicted class."""
    mats, names = [], []
    for fold in range(3):
        with open(ROOT / "confusion" / f"{model}_fold{fold}.csv", encoding="utf-8") as f:
            rows = list(csv.reader(f))
        names = rows[0][1:]
        mats.append(np.array([[int(v) for v in r[1:]] for r in rows[1:]]))
    return mats, names


def main():
    runs = defaultdict(list)
    for r in read(ROOT / "all_results_final.csv"):
        runs[r["method"]].append(r)
    print("Table 3. Crop level, mean +/- sample std over 3 patient-level folds")
    keys = ["accuracy", "precision", "recall", "f1"]
    table = {m: [(st.mean(v), st.stdev(v)) for k in keys for v in [[float(r[k]) for r in rs]]]
             for m, rs in runs.items()}
    print(f'{"method":16}' + "".join(f"{k:>16}" for k in keys))
    for m, vals in sorted(table.items(), key=lambda kv: -kv[1][3][0]):
        print(f"{m:16}" + "".join(f"{a:>9.3f} ±{s:.3f}" for a, s in vals))

    print("\nTable 4. Patient level (229 patients)")
    for r in read(ROOT / "patient_level_results.csv"):
        print(f'{r["method"]:22}accuracy={float(r["patient_acc"]):.3f}  macro-F1={float(r["patient_macro_f1"]):.3f}')

    for model in ("app_model", "efficientnet_b0_ft", "dinov2_small_ft"):
        mats, names = confusion(model)
        cm = sum(mats)
        tp = np.diag(cm)
        f1 = 2 * tp / (cm.sum(0) + cm.sum(1))
        print(f"\n{model}: per-class F1, folds pooled ({cm.sum()} crops)")
        for i in np.argsort(-f1):
            print(f"  {names[i]:36}{f1[i]:.3f}")
        ex = cm[EXANTHEMS]
        wrong = ex.sum() - tp[EXANTHEMS].sum()
        inside = cm[np.ix_(EXANTHEMS, EXANTHEMS)].sum() - tp[EXANTHEMS].sum()
        rest = [i for i in range(9) if i not in EXANTHEMS]
        merged = (cm[np.ix_(EXANTHEMS, EXANTHEMS)].sum() + tp[rest].sum()) / cm.sum()
        print(f"  exanthem errors that go to another exanthem: {inside}/{wrong} = {inside / wrong:.1%}")
        print(f"  accuracy with the five exanthems merged: {merged:.1%}")


if __name__ == "__main__":
    main()
