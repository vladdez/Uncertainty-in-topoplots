# Task 1 and Task 2 without the participants flagged by scripts/data_quality.R
# (supplement, Data quality: sensitivity analyses). Same models as pages/task1.qmd and
# pages/task2.qmd; the fits on all participants must reproduce the published numbers
# before the refits are used.
#
# pages/quality.qmd sources this file and writes the numbers when it renders. It can also
# be run on its own, from the project root:
#   Rscript scripts/flagged_participants_sensitivity.R          # print only
#   Rscript scripts/flagged_participants_sensitivity.R --write  # also update numbers.json

source("scripts/analysis_setup.R")
source("scripts/task1_trials.R")
source("scripts/task2_trials.R")
source("scripts/data_quality.R")

# As in pages/task2.qmd.
task2_model <- task2 %>%
  transmute(
    ID = factor(ID),
    stimulus = factor(stimulus),
    vistype = relevel(factor(vistype), ref = "basic"),
    pattern = factor(pattern),
    position_c = as.integer(position) - 11,
    score = as.numeric(score)
  ) %>%
  filter(complete.cases(.))

published <- jsonlite::read_json(manuscript_numbers_path)

# Dunnett-type simultaneous intervals and p values (max-|z|) from parameter draws.
simultaneous <- function(point, draws, levels) {
  ref <- which(levels == "basic")
  others <- setdiff(seq_along(levels), ref)
  d <- draws[, others, drop = FALSE] - draws[, ref]
  s <- apply(d, 2, sd)
  z <- sweep(sweep(d, 2, colMeans(d)), 2, s, "/")
  m <- apply(abs(z), 1, max)
  crit <- unname(quantile(m, 0.95))
  est <- unname((point - point[ref])[others])
  tibble::tibble(
    vistype = levels[others], difference = est,
    lower = est - crit * s, upper = est + crit * s,
    p_draws = vapply(abs(est / s), \(x) mean(m >= x), numeric(1))
  )
}

fit_task1 <- function(d) {
  f <- correct ~ vistype + pattern + position_c +
    (1 | ID) + (1 | stimulus) + (1 | wrong_image)
  fit <- lme4::glmer(f, data = d, family = binomial,
                     control = lme4::glmerControl(optimizer = "bobyqa"))
  full <- glmmTMB(f, data = d, family = binomial)
  null <- update(full, . ~ . - vistype)
  lrt <- anova(null, full)
  lv <- levels(d$vistype)
  grid <- tidyr::expand_grid(
    vistype = factor(lv, levels = lv),
    pattern = factor(levels(d$pattern), levels = levels(d$pattern)), position_c = 0
  )
  X <- model.matrix(~ vistype + pattern + position_c, grid)
  stopifnot(identical(colnames(X), names(lme4::fixef(fit))))
  sd_re <- sqrt(sum(as.data.frame(lme4::VarCorr(fit))$vcov))
  # Gauss-Hermite nodes and weights (Golub-Welsch), order 20.
  k <- 20
  J <- matrix(0, k, k)
  J[cbind(1:(k - 1), 2:k)] <- J[cbind(2:k, 1:(k - 1))] <- sqrt(seq_len(k - 1) / 2)
  e <- eigen(J, symmetric = TRUE)
  w <- e$vectors[1, ]^2
  average <- function(eta) {
    p <- Reduce(`+`, lapply(seq_len(k), \(i) w[i] * plogis(eta + sqrt(2) * sd_re * e$values[i])))
    vapply(lv, \(v) rowMeans(p[, as.character(grid$vistype) == v, drop = FALSE]), numeric(nrow(p)))
  }
  set.seed(20261102)
  b <- MASS::mvrnorm(10000, lme4::fixef(fit), as.matrix(vcov(fit)))
  point <- average(matrix(X %*% lme4::fixef(fit), nrow = 1))
  list(chi = lrt$Chisq[2], df = lrt[["Chi Df"]][2], p = lrt[["Pr(>Chisq)"]][2],
       n = nrow(d), converged = length(fit@optinfo$conv$lme4) == 0,
       contrasts = simultaneous(as.numeric(point), average(b %*% t(X)), lv) |>
         rename(p_adjusted = p_draws))
}

expected_score <- function(eta, c0, c1) {
  p0 <- 1 - plogis(eta - c0)
  p1 <- plogis(eta - c1)
  p1 + (1 - p0 - p1) * plogis(eta)
}

fit_task2 <- function(d) {
  # update() on a refit needs the data by name.
  assign("task2_fit_data", d, envir = globalenv())
  fit <- glmmTMB(
    score ~ vistype + pattern + position_c +
      (1 | ID) + (1 | stimulus) + (1 | stimulus:vistype),
    family = ordbeta(link = "logit"), data = task2_fit_data
  )
  null <- update(fit, . ~ . - vistype)
  stopifnot(fit$fit$convergence == 0, isTRUE(fit$sdr$pdHess), null$fit$convergence == 0)
  lrt <- anova(null, fit)
  g <- ref_grid(fit, at = list(position_c = 0))
  lv <- levels(d$vistype)
  nodes <- qnorm((seq_len(201) - 0.5) / 201)
  par <- fit$fit$par
  score_from <- function(par) {
    eta <- drop(g@linfct %*% par[names(par) == "beta"])
    cuts <- par[names(par) == "psi"]
    s <- sqrt(sum(exp(2 * par[names(par) == "theta"])))
    y <- rowMeans(expected_score(outer(eta, s * nodes, `+`), cuts[1], cuts[2]))
    vapply(lv, \(v) mean(y[as.character(g@grid$vistype) == v]), numeric(1))
  }
  set.seed(20261118)
  draws <- MASS::mvrnorm(4000, par, fit$sdr$cov.fixed)
  colnames(draws) <- names(par)
  scores <- t(apply(draws, 1, score_from))
  set.seed(20261118)
  tests <- contrast(emmeans(fit, ~vistype, at = list(position_c = 0)),
                    method = "trt.vs.ctrl", ref = "basic", adjust = "mvt") |>
    as.data.frame() |>
    transmute(vistype = stringr::str_remove(contrast, " - basic$"), p_adjusted = p.value)
  list(chi = lrt$Chisq[2], df = lrt[["Chi Df"]][2], p = lrt[["Pr(>Chisq)"]][2],
       n = nrow(d), estimates = score_from(par),
       contrasts = simultaneous(score_from(par), scores, lv) |>
         select(-p_draws) |> left_join(tests, by = "vistype"))
}

keep <- function(d) droplevels(d[!as.integer(as.character(d$ID)) %in% flagged_ids, ])
stopifnot(length(flagged_ids) == published$quality$n_flagged)

# The four fits are independent: run them in parallel (forked, so not on Windows).
fits <- parallel::mclapply(
  list(
    task1_all = \() fit_task1(task1_model),
    task1_kept = \() fit_task1(keep(task1_model)),
    task2_all = \() fit_task2(task2_model),
    task2_kept = \() fit_task2(keep(task2_model))
  ),
  \(f) f(),
  mc.cores = if (.Platform$OS.type == "windows") 1L else min(4L, parallel::detectCores())
)
stopifnot(!vapply(fits, inherits, logical(1), "try-error"),
          fits$task1_all$converged, fits$task1_kept$converged)
list2env(fits, environment())

show <- function(label, x) {
  cat(sprintf("\n%s: n = %d, chi2(%d) = %.2f, p = %.4f\n", label, x$n, x$df, x$chi, x$p))
  print(as.data.frame(x$contrasts |> mutate(across(c(difference, lower, upper), \(v) round(100 * v, 2)))))
}
show("Task 1, all", task1_all)
show("Task 1, without flagged", task1_kept)
show("Task 2, all", task2_all)
show("Task 2, without flagged", task2_kept)

# The fits on all participants must match the published numbers.
interval_text <- \(d) sprintf("%s [%s, %s]", signed_text(100 * d$difference),
                              signed_text(100 * d$lower), signed_text(100 * d$upper))
published_task1 <- setNames(
  vapply(published$task1$comparison, \(r) r$all, ""),
  vapply(published$task1$comparison, \(r) r$vistype, "")
)
stopifnot(
  p_text(task1_all$p) == published$task1$overall_p_all,
  p_text(task2_all$p) == published$task2$overall_p,
  identical(interval_text(task1_all$contrasts),
            unname(published_task1[task1_all$contrasts$vistype])),
  sum(task2_all$contrasts$p_adjusted < .05) == published$task2$n_contrasts_significant
)
cat("\nPublished numbers reproduced on all participants.\n")

summarise_refit <- function(all, kept) {
  significant <- \(x) x$contrasts$p_adjusted < .05
  stopifnot(identical(all$contrasts$vistype, kept$contrasts$vistype))
  list(
    n_trials = format(kept$n, big.mark = ","),
    overall_chi = sprintf("%.1f", kept$chi), overall_df = kept$df,
    overall_p = p_text(kept$p), overall_significant = kept$p < .05,
    n_changed = sum(significant(all) != significant(kept)),
    n_significant = sum(significant(kept)),
    min_p = p_text(min(kept$contrasts$p_adjusted)),
    max_shift = sprintf("%.1f", 100 * max(abs(kept$contrasts$difference - all$contrasts$difference)))
  )
}
result <- list(
  n_participants = dplyr::n_distinct(keep(task1_model)$ID),
  task1 = summarise_refit(task1_all, task1_kept),
  task2 = summarise_refit(task2_all, task2_kept)
)
str(result)
if ("--write" %in% commandArgs(trailingOnly = TRUE)) {
  write_manuscript_numbers("flagged_refit", result)
  cat("Wrote section flagged_refit to numbers.json\n")
}
