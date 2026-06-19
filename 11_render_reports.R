# 00_setup.R
# Cài và gọi package cần thiết

source("functions/packages.R")

load_or_install(core_pkgs)

# Package nặng/tuỳ chọn: cài khi script liên quan cần dùng
optional_available <- sapply(model_pkgs, requireNamespace, quietly = TRUE)

dir.create("data/processed", showWarnings = FALSE, recursive = TRUE)
dir.create("outputs/tables", showWarnings = FALSE, recursive = TRUE)
dir.create("outputs/figures", showWarnings = FALSE, recursive = TRUE)
dir.create("outputs/models", showWarnings = FALSE, recursive = TRUE)

source("functions/utils_io.R")
source("functions/utils_stats.R")
source("functions/utils_plots.R")
source("functions/utils_epidemiology.R")

message("Setup completed.")
