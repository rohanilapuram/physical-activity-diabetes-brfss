# Physical Activity and Diabetes Prevalence

**A cross-sectional analysis of BRFSS 2015**
Rohan Reddy Ilapuram | M.S. Statistics, Virginia Tech

An epidemiological and machine learning study examining the association between recent physical activity and self-reported diabetes, and evaluating how training-set upsampling changes logistic regression classification performance.

[Research report (PDF)](reports/physical_activity_diabetes_report.pdf) · [Presentation (PowerPoint)](reports/physical_activity_diabetes_presentation.pptx) · [R analysis](analysis.Rmd)

## Research objectives

- Compare diabetes prevalence between active and inactive respondents.
- Estimate crude and adjusted odds ratios using binary logistic regression.
- Assess sensitivity to alternative age coding and check model diagnostics.
- Evaluate the precision–recall trade-off introduced by upsampling the minority class.

## Dataset and study population

The study uses the [Diabetes Health Indicators dataset](https://www.kaggle.com/datasets/alexteboul/diabetes-health-indicators-dataset), a cleaned extract of the [CDC's 2015 BRFSS](https://www.cdc.gov/brfss/annual_data/annual_2015.html). After excluding 4,631 respondents with prediabetes, the analytic sample contained **249,049 respondents**.

| Outcome | Respondents | Percentage |
|---|---:|---:|
| No diabetes | 213,703 | 85.81% |
| Diabetes | 35,346 | 14.19% |
| Total | 249,049 | 100.00% |

The analyses are **unweighted** and describe the analytic sample rather than nationally representative population estimates.

### Features

- Main exposure: recent physical activity (active versus inactive).
- Adjustment variables: age, BMI, smoking, high blood pressure, high cholesterol, general health, physical health, mental health, difficulty walking, income, and education.
- Outcome: self-reported diabetes (binary, prediabetes excluded).

## Methodology

1. Clean the outcome, explore class imbalance, and visualize health characteristics and associations.
2. Create a stratified 70/30 train/test split (seed 123), yielding 174,336 training and 74,713 test respondents.
3. Fit crude and adjusted logistic regressions using original, non-upsampled training observations. Calculate odds ratios and 95% Wald confidence intervals.
4. Perform sensitivity analysis using age as a factor and examine variance inflation factors (VIF).
5. Compare logistic regression on original training data and randomly upsampled training data using five-fold stratified cross-validation. Apply upsampling only to the training portion of each fold.
6. Evaluate the two models on the same untouched test set. Report recall, precision, F1, balanced accuracy and precision–recall AUC, with ROC AUC for the upsampled model.

## Association results

| Physical activity | Respondents | Diabetes cases | Prevalence |
|---|---:|---:|---:|
| Inactive | 60,271 | 13,059 | 21.67% |
| Active | 188,778 | 22,287 | 11.81% |

The difference in observed prevalence was **9.86 percentage points** (inactive minus active). Inactive respondents also had higher observed prevalence in all 13 age categories.

![Diabetes prevalence by age and physical activity](figures/original/Diabetes_prevalence_by_age_activity.png)

| Model | Odds ratio (active vs. inactive) | 95% confidence interval |
|---|---:|---:|
| Crude | 0.482 | 0.468–0.496 |
| Adjusted | 0.961 | 0.930–0.994 |
| Adjusted with categorical age | 0.955 | 0.923–0.988 |

After adjustment, the association was much smaller: active respondents had an estimated 3.9% lower odds of self-reported diabetes, conditional on the included covariates. This cross-sectional result is an association, not a causal estimate.

## Classification results

### Five-fold cross-validation

| Training data | Recall | Precision | F1 | Balanced accuracy | PR AUC |
|---|---:|---:|---:|---:|---:|
| Original | 0.162 | 0.547 | 0.250 | 0.570 | 0.411 |
| Upsampled | 0.765 | 0.317 | 0.448 | 0.746 | 0.409 |

### Held-out test set

| Training data | Recall | Precision | F1 | Balanced accuracy | PR AUC |
|---|---:|---:|---:|---:|---:|
| Original | 0.159 | 0.537 | 0.246 | 0.568 | 0.409 |
| Upsampled | 0.765 | 0.316 | 0.447 | 0.745 | 0.407 |

At the fixed 0.50 classification threshold, upsampling increased recall from **15.9% to 76.5%** and reduced precision from **53.7% to 31.6%**. The PR AUC values remained nearly identical, suggesting that the change in classification performance reflects a trade-off at this threshold, not an improvement in discrimination across thresholds.

The upsampled classifier achieved a held-out ROC AUC of **0.821**.

![Held-out ROC curve for the upsampled model](figures/original/ROC_curve.png)

All values above are from the original report. The result tables are also available as [CSV files](results/reported/).

## Reproduce the analysis

**Tools:** R, R Markdown, tidyverse, caret, pROC, PRROC, ggplot2, corrplot.

1. Install R and RStudio (or R with Pandoc available).
2. Download or copy the original CSV according to [data setup instructions](data/README.md).
3. Set your R working directory to the repository root.
4. Run the following in the R console:

```r
source("scripts/install_dependencies.R")
source("scripts/run_analysis.R")
```

Or run from a terminal with Rscript available:

```bash
Rscript scripts/install_dependencies.R
Rscript scripts/run_analysis.R
```

The rendered HTML is written to `reports/generated/`, new visualizations to `figures/generated/`, and recalculated results to `results/generated/`. The original R Markdown code has been retained with portable relative paths, an HTML rendering default, and a results-export chunk. The original reports and plots remain unchanged. Package versions and R's session information from new runs are recorded in the generated results.

To regenerate the presentation, run `rmarkdown::render("presentation.Rmd", output_dir = "reports/generated")` after creating that directory. The original presentation is already available in the reports folder.

## Repository structure

```text
analysis.Rmd        Original R statistical analysis, adapted for portability
presentation.Rmd    Original presentation source, with portable data paths
data/               Data source and setup instructions
scripts/            Dependency installation and analysis runner
figures/original/   Original exploratory and evaluation plots
results/reported/   Published prevalence, odds ratios, and model metrics
reports/            Original final report and PowerPoint presentation
```

## Limitations and future work

- Cross-sectional, self-reported data cannot establish whether activity preceded the diabetes diagnosis.
- Prevalence and regression estimates are unweighted; survey weights, strata, and primary sampling units would be required for design-based population inference.
- Upsampling changes the training class proportions, so its predicted probabilities require calibration before risk interpretation.
- Future work could compare models at a common target recall or precision, assess probability calibration, and apply survey-design-aware or longitudinal methods.

This is an educational analysis of historical survey data, not a validated diagnostic or clinical decision tool.

## References and attribution

- Alex Teboul. [Diabetes Health Indicators Dataset](https://www.kaggle.com/datasets/alexteboul/diabetes-health-indicators-dataset).
- Centers for Disease Control and Prevention. [2015 BRFSS survey data and documentation](https://www.cdc.gov/brfss/annual_data/annual_2015.html).
- Diabetes Prevention Program Research Group (2002). [Reduction in the incidence of type 2 diabetes with lifestyle intervention or metformin](https://doi.org/10.1056/NEJMoa012512).
- Smith et al. (2016). [Physical activity and incident type 2 diabetes mellitus: a systematic review and dose–response meta-analysis](https://doi.org/10.1007/s00125-016-4079-0).
- As acknowledged in the original presentation, the analysis was adapted from Jack Griffin's Diabetes Risk Classification R project.
