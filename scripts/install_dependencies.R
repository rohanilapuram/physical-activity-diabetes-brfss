# Install exactly the libraries used by the original analysis and R Markdown.
packages <- c(
  "tidyverse", "nnet", "car", "caret", "janitor", "gridExtra",
  "corrplot", "pscl", "pROC", "PRROC", "knitr", "rmarkdown"
)
missing <- packages[!vapply(packages, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing)) {
  install.packages(missing, repos = "https://cloud.r-project.org")
}
