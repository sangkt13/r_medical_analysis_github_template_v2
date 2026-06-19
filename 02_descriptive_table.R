fmt_p <- function(p) {
  dplyr::case_when(
    is.na(p) ~ NA_character_,
    p < 0.001 ~ "<0.001",
    TRUE ~ sprintf("%.3f", p)
  )
}

normality_p <- function(x) {
  x <- stats::na.omit(x)
  if (length(x) < 3 || length(x) > 5000) return(NA_real_)
  stats::shapiro.test(x)$p.value
}

choose_numeric_test <- function(x, g) {
  p1 <- normality_p(x[g == levels(g)[1]])
  p2 <- normality_p(x[g == levels(g)[2]])
  is_normal <- !is.na(p1) && !is.na(p2) && p1 >= 0.05 && p2 >= 0.05

  if (is_normal) {
    res <- stats::t.test(x ~ g)
    method <- "Independent t-test"
  } else {
    res <- stats::wilcox.test(x ~ g, exact = FALSE)
    method <- "Mann-Whitney U test"
  }

  tibble::tibble(
    method = method,
    p_normal_group_1 = p1,
    p_normal_group_2 = p2,
    p_value = res$p.value,
    p_value_formatted = fmt_p(res$p.value)
  )
}

detect_outliers_iqr <- function(x) {
  q <- stats::quantile(x, probs = c(0.25, 0.75), na.rm = TRUE)
  iqr <- q[2] - q[1]
  lower <- q[1] - 1.5 * iqr
  upper <- q[2] + 1.5 * iqr
  x < lower | x > upper
}
