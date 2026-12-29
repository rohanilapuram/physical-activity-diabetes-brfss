# Run from the repository root after installing dependencies.
if (!file.exists("analysis.Rmd")) stop("Run this script from the repository root.")
if (!file.exists(file.path("data", "diabetes_health_indicators_dataset.csv"))) {
  stop("Dataset not found. Follow data/README.md.")
}
if (!requireNamespace("rmarkdown", quietly = TRUE)) {
  stop("Install dependencies first: source('scripts/install_dependencies.R').")
}
dir.create(file.path("reports", "generated"), recursive = TRUE, showWarnings = FALSE)
rmarkdown::render(
  "analysis.Rmd",
  output_format = "html_document",
  output_dir = file.path("reports", "generated"),
  envir = new.env()
)
