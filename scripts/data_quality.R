# Sample definition and data-quality screen (audit U14).
# Sourced after scripts/analysis_setup.R, which defines `survey_raw` and `data`.
#
# Sample definition (applied in analysis_setup.R):
#   1. Records started on or after the study launch date (2026-07-24). Earlier
#      records are test/pilot runs of the questionnaire.
#   2. Records that reached page 51 (TIME051 present). Page 51 (open feedback)
#      is the last questionnaire page; pages 52-53 only lead to the optional
#      raffle, so FINISHED = 0 or LASTPAGE = 52 does not mean an incomplete
#      questionnaire.
#
# Quality screen (flags only; the main analyses keep everyone, the flagged
# participants are dropped in sensitivity analyses):
#   - Speeding: SoSci Survey's relative speed index TIME_RSI > speed_cutoff
#     (completed at more than twice the typical speed; Leiner, 2019). Strictly
#     above: a value of exactly 2.00 is not flagged (decided 19 Nov 2026).
#   - Straight-lining: the same rating for all 28 rating items (A301–A304).

study_launch_date <- as.Date("2026-07-24")
# The survey was closed on 1 Dec 2026 (you, 4 Dec 2026); no record may start later.
study_close_date <- as.Date("2026-12-01")
# Single definition of the speeding cutoff; pages/quality.qmd uses it for the
# text, the dashed line and the label.
speed_cutoff <- 2

survey_records <- survey_raw %>% dplyr::slice(-1)
stopifnot(all(as.Date(survey_records$STARTED) <= study_close_date, na.rm = TRUE))
completed_records <- survey_records %>%
  filter(!is.na(readr::parse_number(TIME051)))

pre_launch_completed <- completed_records %>%
  filter(as.Date(STARTED) < study_launch_date)
n_pre_launch_completed <- nrow(pre_launch_completed)
pre_launch_dates <- sort(unique(as.Date(pre_launch_completed$STARTED)))

n_started_after_launch <- survey_records %>%
  filter(as.Date(STARTED) >= study_launch_date) %>%
  nrow()
n_incomplete_after_launch <- n_started_after_launch - nrow(data)

rating_item_columns <- grep("^A30[1-4]_[0-9]{2}$", names(data), value = TRUE)

quality_flags <- data %>%
  transmute(
    ID,
    time_rsi = readr::parse_number(TIME_RSI),
    speeding = !is.na(time_rsi) & time_rsi > speed_cutoff
  ) %>%
  left_join(
    data %>%
      select(ID, all_of(rating_item_columns)) %>%
      tidyr::pivot_longer(-ID, values_to = "response") %>%
      mutate(rating = readr::parse_number(as.character(response))) %>%
      group_by(ID) %>%
      summarise(
        n_ratings = sum(!is.na(rating)),
        straight_lining = n_ratings == length(rating_item_columns) &
          dplyr::n_distinct(rating, na.rm = TRUE) == 1,
        .groups = "drop"
      ),
    by = "ID"
  ) %>%
  mutate(flagged = speeding | straight_lining)

flagged_ids <- quality_flags$ID[quality_flags$flagged]
