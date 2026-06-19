read_analysis_plan <- function(path = "config/analysis_plan.yml") {
  if (!file.exists(path)) stop("Không tìm thấy analysis_plan.yml")
  yaml::read_yaml(path)
}

read_codebook <- function(path = "codebook/variable_dictionary.csv") {
  if (!file.exists(path)) stop("Không tìm thấy codebook/variable_dictionary.csv")
  readr::read_csv(path, show_col_types = FALSE) |>
    janitor::clean_names()
}

read_main_data <- function(plan) {
  path <- plan$project$data_file
  if (!file.exists(path)) stop(paste("Không tìm thấy file dữ liệu:", path))

  ext <- tools::file_ext(path)
  dat <- switch(
    tolower(ext),
    "csv" = readr::read_csv(path, show_col_types = FALSE),
    "xlsx" = readxl::read_excel(path),
    "xls" = readxl::read_excel(path),
    stop("Chỉ hỗ trợ csv/xlsx/xls trong template này.")
  )

  dat |>
    janitor::clean_names()
}

save_xlsx <- function(x, path) {
  dir.create(dirname(path), showWarnings = FALSE, recursive = TRUE)
  writexl::write_xlsx(x, path)
}
