safe_install <- function(pkg) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    install.packages(pkg, dependencies = TRUE)
  }
}

load_or_install <- function(pkgs) {
  for (pkg in pkgs) {
    safe_install(pkg)
    suppressPackageStartupMessages(library(pkg, character.only = TRUE))
  }
}

core_pkgs <- c(
  "tidyverse", "readr", "readxl", "janitor", "yaml", "gtsummary",
  "broom", "writexl", "rmarkdown", "knitr", "DT", "plotly",
  "flexdashboard"
)

model_pkgs <- c(
  "car", "performance", "lme4", "broom.mixed", "survival",
  "survminer", "pROC", "factoextra", "cluster", "fpc", "NbClust",
  "rsample", "yardstick", "recipes", "parsnip", "workflows",
  "rstanarm"
)
