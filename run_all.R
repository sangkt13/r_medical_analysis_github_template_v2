# 01_import_validate.R
# Nhập dữ liệu, đọc codebook và kiểm tra chất lượng dữ liệu

source("scripts/00_setup.R")

plan <- read_analysis_plan()
codebook <- read_codebook()
data <- read_main_data(plan)

expected_vars <- codebook$variable
missing_vars <- setdiff(expected_vars, names(data))
extra_vars <- setdiff(names(data), expected_vars)

missing_summary <- data |>
  summarise(across(everything(), ~sum(is.na(.)))) |>
  pivot_longer(everything(), names_to = "variable", values_to = "missing_n") |>
  mutate(missing_percent = round(100 * missing_n / nrow(data), 2))

type_summary <- tibble(
  variable = names(data),
  class = sapply(data, \(x) paste(class(x), collapse = ", ")),
  n_unique = sapply(data, \(x) length(unique(x)))
)

duplicate_id <- tibble()
id_var <- plan$variables$id
if (id_var %in% names(data)) {
  duplicate_id <- data |>
    count(.data[[id_var]]) |>
    filter(n > 1)
}

numeric_outlier_summary <- data |>
  select(where(is.numeric)) |>
  summarise(across(everything(), ~sum(detect_outliers_iqr(.), na.rm = TRUE))) |>
  pivot_longer(everything(), names_to = "variable", values_to = "iqr_outlier_n")

readr::write_csv(data, "data/processed/clean_data.csv")

save_xlsx(
  list(
    missing_summary = missing_summary,
    type_summary = type_summary,
    missing_expected_variables = tibble(variable = missing_vars),
    extra_variables = tibble(variable = extra_vars),
    duplicate_id = duplicate_id,
    numeric_outlier_summary = numeric_outlier_summary
  ),
  "outputs/tables/01_data_validation.xlsx"
)

message("Data validation completed.")
