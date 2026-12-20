# Data preparation, training and evaluation

Code and results behind the paper *Patient-Level Evaluation of Image Classifiers for
Paediatric Skin Disease Recognition on the DermoPed Dataset*.

The images are **not** in this repository. Download DermoPed 1.0.0 from
[Zenodo](https://doi.org/10.5281/zenodo.20829589) (CC BY 4.0, nine ZIP files).

## Steps

Run the data scripts on the computer that holds the nine ZIP files. `<DATA>` is that folder.

| Step | Command | Output |
|---|---|---|
| 1. List all images | `python ml/data/make_inventory.py <DATA>` | `inventory.csv` |
| 2. Patient-level folds | `python ml/data/make_splits.py <DATA> 3 42` | `splits.csv` |
| 3. Export crops as JPEG | `python ml/data/export_crops.py <DATA>` | `dermo_crops/`, `manifest.csv` |
| 4. Check the crops | `python ml/data/verify_crops.py <DATA> <class>` | repairs broken files |
| 5. Zip for Google Drive | `python ml/data/make_parts.py <DATA>` | `upload/dermo_*.zip` |
| 6. Train and evaluate | `ml/notebooks/dermoped_training.ipynb` (Colab, GPU) | `results/` |
| 7. App model | `python ml/app_model.py` (`features`, `evaluate`, `train`) | `server/model/dermi_head.npz` |
| 8. Rebuild the tables | `python ml/summarize_results.py` | printed tables |

Steps 1-5 need Pillow, step 7 needs `server/requirements.txt` and scikit-learn, step 8 needs numpy. `data/splits.csv` holds the folds used in the paper.

## Protocol

- 229 patients, 45,784 curated crops. At most 200 crops per patient are used: 26,396 crops.
- 3-fold cross-validation. All crops of one patient stay in the same fold.
- k = 3 because the smallest class (pediculosis) has only three patients.
- No model selection on the test fold: the last epoch is reported.

## Results (mean over 3 folds)

| Method | Accuracy | Macro precision | Macro recall | Macro F1 |
|---|---|---|---|---|
| DINOv2-base + SVM (used in the app) | **0.459** | **0.373** | 0.331 | **0.328** |
| DINOv2-small, fine-tuned | 0.437 | 0.316 | **0.333** | 0.307 |
| EfficientNet-B0, fine-tuned | 0.438 | 0.306 | 0.329 | 0.295 |
| DINOv2-base + k-NN | 0.388 | 0.299 | 0.291 | 0.279 |
| EfficientNet-B0 + SVM | 0.400 | 0.311 | 0.256 | 0.257 |
| EfficientNet-B0 + k-NN | 0.343 | 0.258 | 0.249 | 0.234 |
| DINOv2-base + random forest | 0.445 | 0.343 | 0.227 | 0.206 |
| EfficientNet-B0 + random forest | 0.414 | 0.339 | 0.204 | 0.182 |

## The app model

`app_model.py` evaluates and trains the model that runs in `server/`: DINOv2-base + SVM. The predicted
class score is the sum of the pairwise SVM margins, clipped to -1..1, instead of the usual vote count.
This gives useful percentages (crop level: accuracy 0.475, macro F1 0.319).

| Photos per patient | Accuracy | Macro F1 | Correct class in top 3 |
|---|---|---|---|
| 1 | 0.486 | 0.332 | 0.794 |
| 2 | 0.526 | 0.347 | 0.818 |
| 3 | 0.536 | 0.354 | 0.827 |
| 5 | 0.554 | 0.369 | 0.836 |
| all crops | 0.590 | 0.441 | 0.843 |

- Every patient has the same weight; mean of 200 random draws of photos. Files: `results/app_model_*.csv`.
- Baselines: always the largest class 0.328; always the three largest classes 0.729.
- With 3 photos the model is confident (top probability of at least 0.40) for 45% of patients and is then
  right for 70%. Below 0.40 it is right for 41%, and the app says that it is not sure.
- The score rule, the temperature and the 0.40 limit were chosen on these same out-of-fold predictions, so
  the numbers may be slightly optimistic.
- The final model is trained on 224 patients. The five demo patients (`DEMO_PATIENTS`) are left out.

This is a course project, not a diagnostic tool.
