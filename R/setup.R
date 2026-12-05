# Shared setup for the R Markdown analyses (03-05): paths, labels, data loaders and model helpers.
suppressPackageStartupMessages({
  library(tidyverse)
  library(sandwich)
  library(lmtest)
  library(jsonlite)
})

# ---- Paths -------------------------------------------------------------------------------------------------------
ROOT <- normalizePath(file.path(dirname(knitr::current_input(dir = TRUE) %||% getwd()), ".."))
DATA <- file.path(ROOT, "data")
MATERIALS <- file.path(ROOT, "materials")
OUT_RES <- file.path(ROOT, "output", "results")
OUT_STAT <- file.path(ROOT, "output", "statistics")
for (out_dir in c(OUT_RES, OUT_STAT)) dir.create(out_dir, showWarnings = FALSE, recursive = TRUE)

# ---- Labels ------------------------------------------------------------------------------------------------------
# "addiction" is the data name of the outcome the paper calls problematic use.
OUTCOMES <- c("loneliness", "socialization", "emotional_dependence", "addiction")
# Baseline wave of each outcome (emotional dependence and problematic use are first measured at week 1).
FIRST_WEEK <- c(loneliness = 0, socialization = 0, emotional_dependence = 1, addiction = 1)
MODALITY_LABELS <- c(Text = "Text", Voice = "Neutral voice", Engaging_Voice = "Engaging voice")
TASK_LABELS <- c(No = "Open-ended", Non_personal = "Non-personal", Personal = "Personal")

# Columns of output/statistics/<analysis>.csv (one row per test).
STAT_COLS <- c("analysis", "section", "outcome", "term", "contrast", "test", "sided", "statistic_name", "df1", "df2",
               "statistic", "p", "p_adjusted", "adjustment", "effect_size_name", "effect_size", "ci_level", "ci_low",
               "ci_high", "n")

# ---- Data --------------------------------------------------------------------------------------------------------
read_data <- function(name, ...) readr::read_csv(file.path(DATA, name), show_col_types = FALSE, ...)

survey_weekly <- function() read_data("survey_weekly.csv", guess_max = 5000)

z <- function(x) (x - mean(x, na.rm = TRUE)) / sd(x, na.rm = TRUE)

# One row per participant (week-4 row: condition, covariates), with baseline and week-4 outcomes (pre_<outcome>,
# post_<outcome>). Age is z-scored over participants; duration is minutes/day, centered within each of the 9
# conditions (dur_c), or log(1 + seconds/day) when it is the outcome (log_dur).
participants <- function(survey = survey_weekly()) {
  outcomes_at <- function(wk, prefix, outcomes = OUTCOMES) {
    survey %>% filter(week == wk) %>% dplyr::select(pid, all_of(setNames(outcomes, paste0(prefix, outcomes))))
  }
  baselines <- map(names(FIRST_WEEK), ~ outcomes_at(FIRST_WEEK[[.x]], "pre_", .x))
  c(list(filter(survey, week == 4), outcomes_at(4, "post_")), baselines) %>%
    reduce(left_join, by = "pid") %>%
    mutate(modality = factor(modality, names(MODALITY_LABELS)), task = factor(task, names(TASK_LABELS)),
           gender = factor(gender), Age_z = z(Age), dur_min = avg_daily_dur / 60, log_dur = log1p(avg_daily_dur)) %>%
    group_by(condition) %>%
    mutate(dur_c = dur_min - mean(dur_min)) %>%
    ungroup()
}

# Replace the modality and task codes with their display labels (factor levels in label order).
label_conditions <- function(df) {
  mutate(df,
         modality = factor(MODALITY_LABELS[as.character(modality)], MODALITY_LABELS),
         task = factor(TASK_LABELS[as.character(task)], TASK_LABELS))
}

# Conversation-behavior prevalence (share of the judged side's messages flagged, days 1-28): user-side
# EmoClassifiers / user messages; assistant-side and exchange-level EmoClassifiers / assistant messages;
# social classifiers / assistant messages judged by the social classifiers.
behavior_rates <- function() {
  counts <- read_data("emoclassifier_counts_day28.csv") %>%
    left_join(read_data("social_classifier_counts_day28.csv"), by = "pid")
  emo <- fromJSON(file.path(MATERIALS, "classifiers", "emoclassifiers_v1_definition.json"), simplifyVector = FALSE)
  soc <- names(fromJSON(file.path(MATERIALS, "classifiers", "social_classifiers.json"), simplifyVector = FALSE))
  user_side <- names(Filter(function(v) v$chunker == "user_message", emo))
  rate <- function(x, n) ifelse(n > 0, x / n, NA_real_)
  counts %>% transmute(
    pid,
    across(all_of(user_side), ~ rate(.x, total_msg_u)),
    across(all_of(setdiff(names(emo), user_side)), ~ rate(.x, total_msg_a)),
    across(all_of(soc), ~ rate(.x, n_msg_a_window)))
}

# ---- Models ------------------------------------------------------------------------------------------------------
# Formula of the pre-registered outcome model; `extra` adds terms, e.g. " + dur_c".
prereg_formula <- function(outcome, extra = "") {
  as.formula(paste0("post_", outcome, " ~ modality + pre_", outcome, " + task + gender + Age_z", extra))
}

# Coefficients with HC3 standard errors: term, b, se, stat (t), p, df (residual).
hc3_coefs <- function(fit) {
  ct <- lmtest::coeftest(fit, vcov. = sandwich::vcovHC(fit, type = "HC3"))
  tibble(term = rownames(ct), b = ct[, 1], se = ct[, 2], stat = ct[, 3], p = ct[, 4], df = fit$df.residual)
}

# HC3 coefficients plus the SD-standardized beta = b x SD(x) / SD(y), with its 95% CI (lo, hi) from the HC3 SE.
# Dummy variables are scaled by 1 / SD(y) only; the intercept has no beta (scale = NA).
standardized_coefs <- function(fit) {
  X <- model.matrix(fit)
  sd_y <- sd(model.response(model.frame(fit)))
  t_crit <- qt(0.975, df.residual(fit))
  scale <- sapply(colnames(X), function(term) {
    x <- X[, term]
    if (term == "(Intercept)") NA_real_ else if (all(x %in% c(0, 1))) 1 / sd_y else sd(x) / sd_y
  })
  hc3_coefs(fit) %>%
    transmute(term, b, se, t = stat, p, scale = unname(scale),
              beta = b * scale, lo = (b - t_crit * se) * scale, hi = (b + t_crit * se) * scale)
}

# Noncentrality parameter at which the noncentral F distribution puts probability q below F_value.
ncp_at_quantile <- function(F_value, df1, df2, q) {
  f <- function(ncp) pf(F_value, df1, df2, ncp = ncp) - q
  if (f(0) < 0) return(0)
  upper <- 1
  while (f(upper) > 0) upper <- upper * 2
  uniroot(f, c(0, upper))$root
}

# HC3 joint Wald F test of the modality and of the task coefficients of an OLS fit, with partial eta squared and its
# 90% CI from noncentral-F inversion. One row per factor.
wald_omnibus <- function(fit, outcome) {
  bind_rows(lapply(c("modality", "task"), function(factor) {
    idx <- grep(paste0("^", factor), names(coef(fit)))
    b <- coef(fit)[idx]
    df1 <- length(idx)
    df2 <- df.residual(fit)
    F_value <- as.numeric(t(b) %*% solve(vcovHC(fit, type = "HC3")[idx, idx, drop = FALSE]) %*% b) / df1
    to_eta2 <- function(ncp) ncp / (ncp + df1 + df2 + 1)
    alpha_tail <- (1 - 0.90) / 2
    tibble(dv = outcome, factor = factor, df1 = df1, df2 = df2, F = F_value,
           p = pf(F_value, df1, df2, lower.tail = FALSE), eta2p = F_value * df1 / (F_value * df1 + df2),
           ci_lo = to_eta2(ncp_at_quantile(F_value, df1, df2, 1 - alpha_tail)),
           ci_hi = to_eta2(ncp_at_quantile(F_value, df1, df2, alpha_tail)))
  }))
}

# ---- Output ------------------------------------------------------------------------------------------------------
# One row of the statistics file; columns not given are NA.
stat_row <- function(...) {
  x <- list(...)
  as_tibble(setNames(lapply(STAT_COLS, function(c) x[[c]] %||% NA), STAT_COLS))
}

# Write output/results/<name>_<item>.csv and return the data.
save_result <- function(name, item, df) {
  write_csv(df, file.path(OUT_RES, paste0(name, "_", item, ".csv")))
  invisible(df)
}

# Plain forest plot: estimate `x` with its interval [xmin, xmax] for each `y`; dashed line at 0.
forest <- function(df, x, y, xmin, xmax) {
  ggplot(df, aes({{ x }}, {{ y }}, xmin = {{ xmin }}, xmax = {{ xmax }})) +
    geom_pointrange(size = 0.2) + geom_vline(xintercept = 0, linetype = 2) + labs(y = NULL)
}

# Write output/statistics/<name>.csv (columns in STAT_COLS order) and return the data.
save_statistics <- function(name, df) {
  df <- df[STAT_COLS]
  write_csv(df, file.path(OUT_STAT, paste0(name, ".csv")), na = "")
  df
}
