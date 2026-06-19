prevalence_ci <- function(events, total, conf.level = 0.95) {
  res <- stats::prop.test(events, total, conf.level = conf.level, correct = FALSE)
  tibble::tibble(
    events = events,
    total = total,
    prevalence = events / total,
    lower_ci = res$conf.int[1],
    upper_ci = res$conf.int[2]
  )
}

incidence_rate <- function(events, person_time, multiplier = 1000) {
  rate <- events / person_time * multiplier
  tibble::tibble(
    events = events,
    person_time = person_time,
    multiplier = multiplier,
    incidence_rate = rate
  )
}

odds_ratio_2x2 <- function(exposed_cases, exposed_controls, unexposed_cases, unexposed_controls) {
  mat <- matrix(
    c(exposed_cases, exposed_controls, unexposed_cases, unexposed_controls),
    nrow = 2,
    byrow = TRUE
  )
  ft <- stats::fisher.test(mat)
  tibble::tibble(
    odds_ratio = unname(ft$estimate),
    lower_ci = ft$conf.int[1],
    upper_ci = ft$conf.int[2],
    p_value = ft$p.value
  )
}
