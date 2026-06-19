# 02_descriptive_table.R
# Tạo bảng mô tả theo nhóm

source("scripts/01_import_validate.R")

group_var <- plan$variables$group
data2 <- data |>
  mutate(
    "{group_var}" := factor(.data[[group_var]], levels = c(0, 1), labels = c("Control", "Treatment"))
  )

table1 <- data2 |>
  select(-any_of(plan$variables$id)) |>
  gtsummary::tbl_summary(
    by = all_of(group_var),
    statistic = list(
      gtsummary::all_continuous() ~ "{mean} ± {sd}",
      gtsummary::all_categorical() ~ "{n} ({p}%)"
    ),
    missing = "ifany"
  ) |>
  gtsummary::add_p() |>
  gtsummary::bold_labels()

save_xlsx(
  list(descriptive_table = gtsummary::as_tibble(table1)),
  "outputs/tables/02_descriptive_table.xlsx"
)

message("Descriptive table completed.")
