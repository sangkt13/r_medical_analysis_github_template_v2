---
title: "Medical Dashboard"
output:
  flexdashboard::flex_dashboard:
    orientation: columns
    vertical_layout: fill
---

```{r setup, include=FALSE}
library(tidyverse)
library(readr)
library(DT)
library(plotly)
data <- read_csv("../data/processed/clean_data.csv", show_col_types = FALSE) |>
  mutate(group = factor(group, levels = c(0, 1), labels = c("Control", "Treatment")))
```

Column {data-width=350}
-----------------------------------------------------------------------

### Sample size

```{r}
valueBox(nrow(data), caption = "Patients")
```

### Response rate

```{r}
valueBox(
  paste0(round(mean(data$response == 1, na.rm = TRUE) * 100, 1), "%"),
  caption = "Response"
)
```

Column {data-width=650}
-----------------------------------------------------------------------

### VAS by group

```{r}
p <- ggplot(data, aes(x = group, y = vas_8w)) +
  geom_boxplot() +
  geom_jitter(width = 0.12, alpha = 0.5) +
  labs(x = "Group", y = "VAS at 8 weeks")
plotly::ggplotly(p)
```

### Data table {.tabset}

```{r}
DT::datatable(data, filter = "top", options = list(pageLength = 10, scrollX = TRUE))
```
