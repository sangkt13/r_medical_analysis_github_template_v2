---
title: "Medical Data Analysis Report"
author: "Research team"
date: "`r Sys.Date()`"
output:
  html_document:
    toc: true
    toc_float: true
    number_sections: true
  word_document: default
---

```{r setup, include=FALSE}
knitr::opts_chunk$set(echo = TRUE, warning = FALSE, message = FALSE)
library(tidyverse)
library(readr)
library(gtsummary)
```

# 1. Mục tiêu

Báo cáo này được tạo tự động từ dữ liệu trong `data/raw` và quy tắc trong `config/analysis_plan.yml`.

# 2. Dữ liệu

```{r}
data <- read_csv("../data/processed/clean_data.csv", show_col_types = FALSE)
glimpse(data)
```

# 3. Missing data

```{r}
data |>
  summarise(across(everything(), ~sum(is.na(.)))) |>
  pivot_longer(everything(), names_to = "variable", values_to = "missing_n")
```

# 4. Thống kê mô tả

```{r}
data |>
  mutate(group = factor(group, levels = c(0, 1), labels = c("Control", "Treatment"))) |>
  select(-id) |>
  tbl_summary(by = group) |>
  add_p()
```

# 5. Biểu đồ

```{r, echo=FALSE}
knitr::include_graphics("../outputs/figures/10_boxplot_primary_outcome.png")
```

```{r, echo=FALSE}
knitr::include_graphics("../outputs/figures/10_vas_change_lineplot.png")
```

# 6. Diễn giải

Viết diễn giải lâm sàng và thống kê ở đây. Không kết luận nhân quả nếu thiết kế nghiên cứu không cho phép.
