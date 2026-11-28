# MedStock – Demo Video Script (~9–10 min)

Say the quoted lines; show what the SCREEN lines say. All numbers come from `ml_forecasting/reports/` and `data_mining/reports/`.

Note: MedStock is a forecasting + data-mining project. Regression metrics (MAE, MSE, RMSE, R²) belong to the demand forecast. Precision / recall / F1 / confusion counts belong to anomaly detection (scored against planted ground truth).

## 0:00 – Title slide (10 s)
**SAY:** "Hello, we are [names], and this is MedStock: a data warehouse, data mining and demand forecasting system for pharmacy inventory."

## 0:10 – 1. Overview (60 s)
**SCREEN:** README top section, then the Overview page.
- **Problem:** "Pharmacies lose money in two ways: they run out of medicines, or they get stuck with stock that expires or sits unsold. Both come from not knowing future demand."
- **Why it matters:** "A stockout is a lost sale and may leave a patient without medicine. Expired stock is wasted money."
- **Users:** "Store managers, procurement staff and chain owners."
- **Objectives:** (1) build a PostgreSQL warehouse, (2) analyse it with OLAP, (3) mine patterns (association rules, clustering, anomalies), (4) forecast demand for 7/14/30 days, (5) turn it into reorder and expiry recommendations on a dashboard.
- **Outcome:** "A prioritised action queue: what to reorder, what is overstocked, which batches expire soon."

## 1:10 – 2. Dataset (60 s)
**SCREEN:** `data/raw/` folder, open `sales.csv` and `medicines.csv`.
- **Source:** "Synthetic data from our own day-by-day pharmacy simulator (`data_generator`): demand with seasonality, trend and noise, a reorder policy, expiry and planted anomalies. Fixed seed, so it is reproducible."
- **Size:** 500 medicines in 10 categories, 5 branches, 30 suppliers, 24 months (2025–2026). About 1.02 M sales lines in 613 k transactions, 80 k purchases, 35 k batches.
- **Attributes:** sales has 9 columns (transaction, date, branch, medicine, batch, quantity, price, discount, total). Forecast input = 36 features built from the past; output = units sold in the next 7/14/30 days. Association rules: input = basket, output = rule.
- **Visualization:** show the Overview charts (revenue trend, category share) and point out seasonality.

## 2:10 – 3. Preprocessing (75 s)
**SCREEN:** `etl/`, validation code, `data_mining/reports/cluster_preprocessing.json`.
- **Cleaning:** validation checks keys, referential integrity, positive prices/quantities and dates. Bad rows are dropped and counted, never invented.
- **Missing values:** none in the clustering features. Stockout days are flagged as censored; lost sales are never imputed.
- **Encoding:** medicines, branches and categories become integer surrogate keys in the star schema.
- **Scaling:** `log1p` on skewed features then `StandardScaler` for clustering. The tree-based forecaster needs no scaling.
- **Split:** chronological, never random. Train 2025-01 → 2026-06, validation 2026-Q3, test 2026-Q4 (used once).

## 3:25 – 4. Flowchart (45 s)
```
CSV / Upload -> Validation -> ETL -> PostgreSQL star schema -> SQL analytics + OLAP
   -> Mining (Apriori, K-Means, Isolation Forest) -> Forecast (HistGradientBoosting)
   -> Decision rules -> FastAPI -> React dashboard
```
**SAY:** "Input is raw CSV. Preprocessing is validation and ETL. Training fits the mining models and the forecaster. Prediction produces demand forecasts. Output is a prioritised action queue."

## 4:10 – 5. Algorithm choice (60 s)
| Task | Chosen | Alternatives |
|---|---|---|
| Forecast | HistGradientBoostingRegressor | naive, moving average 7/28, seasonal naive (baselines) |
| Co-purchase | Apriori | FP-Growth (future) |
| Grouping | K-Means, K by silhouette | DBSCAN, hierarchical |
| Anomalies | Robust z-score + Isolation Forest | plain z-score (distorted by past spikes) |

**SAY:** "Gradient boosting handles 36 lag/rolling features, trains fast on 1.2 M rows, needs no scaling, and had to beat simple baselines to justify itself."

## 5:10 – 6. Training and testing (60 s)
**SCREEN:** terminal running `ml_forecasting/run.py` (or its log), then `forecasting_summary.md` section 9.
- **Training:** compared squared-error vs Poisson loss and raw vs `log1p`; best was squared error + `log1p`. Refit on train + validation.
- **Testing:** scored once on untouched 2026-Q4 (215,000 rows at 7 days).

## 6:10 – 7. Metrics (90 s)
**Forecast, 7-day test (full test set, from the report):**

| Model | MAE | RMSE | WAPE |
|---|---|---|---|
| Naive | 3.06 | 5.34 | 49.7% |
| Moving avg 28 | 2.48 | 4.26 | 40.3% |
| **ML model** | **2.40** | **4.21** | **39.0%** |

Longer horizons are easier in relative terms: WAPE 29.8% at 14 days, 23.1% at 30 days. The model is ~11% biased low at 7 days; say so.

**Regression metrics for the ML model (computed on the test rows stored in `forecasts.csv`, a subsample):**

| Horizon | MAE | MSE | RMSE | R² |
|---|---|---|---|---|
| 7 d | 2.39 | 17.47 | 4.18 | 0.868 |
| 14 d | 3.66 | 41.09 | 6.41 | 0.918 |
| 30 d | 6.08 | 118.92 | 10.91 | 0.946 |

(R² for moving-average-28 at 7 days is 0.864, so the ML gain in R² is small; the clearer win is lower error.) MAPE is not used because many actual values are zero; we use WAPE and MASE.

**Anomaly detection vs 150 planted events:**

| Method | Precision | Recall | F1 |
|---|---|---|---|
| Statistical | 8.7% | 51% | 0.15 |
| Isolation Forest | 8.0% | 68% | 0.14 |
| Both agree | 19.9% | 42% | 0.27 |

Isolation Forest, episode level: 292 true positives, 3,367 false positives; 102 of 150 events detected, 48 missed. True negatives are not meaningful for episodes. A flag means "unusual", not "proven wrong"; requiring both methods roughly doubles precision.

**Clustering:** silhouette 0.22 at K=4. **Association rules:** 14 useful rules, e.g. Mupirocin -> Clotrimazole, confidence 0.81, lift 169.

## 7:40 – 8. Live demo (2 min)
Start: `docker compose up -d`, `uvicorn api.main:app`, `npm run dev` in `frontend`.
1. **Login (10 s):** log in as Admin ("role-based views", fake auth, don't call it secure).
2. **Overview (20 s):** KPIs and action queue; open a CRITICAL item, **Show reason** (under 3 days of cover + forecast), then **Complete**.
3. **OLAP (25 s):** slice to 2026, drill quarter -> month -> day, pivot branch vs category.
4. **Forecast (30 s):** pick a branch + medicine; show 7/14/30-day forecast with 80% range. "If the 7-day forecast is 40 and stock is 20, it flags ORDER NOW."
5. **Mining / Models (20 s):** association pairs, cluster scatter, flagged anomalies.
6. **Upload (15 s):** upload CSVs from `sample_data`; the pipeline runs on them.

## 9:40 – Closing (20 s)
"MedStock runs end to end from raw data to warehouse, mining, forecasting and decisions on a live dashboard. Limitations: synthetic data, forecasts are estimates, recommendations are for inventory only. Future work: LightGBM/Prophet, branch transfers, nightly scheduling. Thank you."

## Check before recording
- Confirm whether branch/category are encoded as features in `ml_forecasting/features/build_features.py` and adjust the Encoding line.
- Run the full stack once beforehand; if you deploy to a free host, wake the API a minute before recording.
