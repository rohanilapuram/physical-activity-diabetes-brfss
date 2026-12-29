# Dataset setup

The analysis uses Alex Teboul's cleaned **Diabetes Health Indicators Dataset** derived from the 2015 Behavioral Risk Factor Surveillance System (BRFSS).

- [Kaggle dataset](https://www.kaggle.com/datasets/alexteboul/diabetes-health-indicators-dataset)
- [CDC 2015 BRFSS annual data and documentation](https://www.cdc.gov/brfss/annual_data/annual_2015.html)

1. Download the three-class original extract (the CSV with outcome column `Diabetes_012`), **not** the artificially balanced binary version.
2. Rename the CSV to `diabetes_health_indicators_dataset.csv` and place it in this folder. If you have the original project archive, copy the identically named CSV from that archive instead.
3. Run the analysis from the repository root. The initial input has 253,680 rows and 22 columns; the analysis excludes code 1 (prediabetes), retaining 249,049 observations. Codes 0 and 2 become NoDiabetes and Diabetes.

The raw CSV and the large original CDC XPT file are intentionally not included in version control. The XPT file is not required for this unweighted analysis. The dataset's original terms and attribution are separate from those of the project code.
