# Curated meaning units for the substantive A305 comment from participant 152
# (CASE 3051; export of 1 Dec 2026). Coding proposed during the 1 Dec 2026
# refresh and approved as proposed (relayed by the coordinating agent) on
# 1 Dec 2026: six rows (Bivariate range x3, Bivariate corner x2, Uncertainty
# markers x1). Run from the Analysis project directory. Existing workbook rows
# are preserved; re-running stops because CASE 3051 is then already coded.
#
# The workbook is keyed on SoSci Survey's CASE number (audit A3, 24 Nov 2026).
# No exclusions were added in this refresh.
suppressPackageStartupMessages(library(dplyr))
path <- file.path("data", "a305_content_analysis.xlsx")
sheet <- "A305 content analysis"

new_rows <- tibble::tribble(
  ~CASE, ~Visualization, ~excerpt, ~Theme, ~`Evaluation intensity`,
  3051, "Bivariate range", "I find the bivariate color plot (range version) to be the most effective visualisation", "Preference", "+2",
  3051, "Bivariate range", "The more saturated colors highlight regions with high activity and low standard error (SE)", "SNR visibility", "+1",
  3051, "Bivariate range", "making the results intuitive to interpret", "Interpretability", "+1",
  3051, "Bivariate corner", "the corner version uses overly bright and diverse colors", "Legend/color mapping", "-1",
  3051, "Bivariate corner", "making it more difficult to interpret without frequently referring back to the legend", "Reading effort", "-1",
  3051, "Uncertainty markers", "I also find the uncertainty markers helpful, as they provide a clear and easily understandable representation of uncertainty", "SNR visibility", "+1"
) |>
  dplyr::mutate(
    CASE = as.integer(CASE),
    # Straight quotes only.
    `Meaning unit` = paste0('("', excerpt, '")')
  ) |>
  dplyr::select(CASE, Visualization, `Meaning unit`, Theme, `Evaluation intensity`)

existing <- readxl::read_xlsx(path, sheet = sheet, col_types = "text")
stopifnot(
  identical(names(existing), names(new_rows)),
  !any(as.character(new_rows$CASE) %in% existing$CASE),
  all(new_rows$Visualization %in% existing$Visualization),
  all(new_rows$Theme %in% existing$Theme),
  all(new_rows$`Evaluation intensity` %in% existing$`Evaluation intensity`),
  !grepl("[‘’“”]", new_rows$`Meaning unit`)
)

# Unknown CASE numbers: every new CASE must be in the analytic sample.
source_lines <- readLines("scripts/analysis_setup.R", warn = FALSE)
data_start <- grep("^get_field <- function", source_lines)
data_end <- grep("^configure_analysis_cache <- function", source_lines) - 1L
project_path <- function(...) file.path(normalizePath(".", winslash = "/"), ...)
eval(parse(text = source_lines[data_start:data_end]))
stopifnot(all(new_rows$CASE %in% data$CASE))

# Every excerpt must occur verbatim in that participant's A305 response.
response <- data$A305_01[match(new_rows$CASE, data$CASE)]
excerpt <- sub('^\\("(.*)"\\)$', "\\1", new_rows$`Meaning unit`)
stopifnot(all(mapply(grepl, excerpt, response, MoreArgs = list(fixed = TRUE))))

workbook <- openxlsx::loadWorkbook(path)
openxlsx::writeData(
  workbook,
  sheet = sheet,
  x = new_rows,
  startRow = nrow(existing) + 2L,
  colNames = FALSE,
  rowNames = FALSE
)
openxlsx::saveWorkbook(workbook, path, overwrite = TRUE)

after <- readxl::read_xlsx(path, sheet = sheet, col_types = "text")
stopifnot(
  nrow(after) == nrow(existing) + nrow(new_rows),
  identical(after[seq_len(nrow(existing)), ], existing)
)
cat("Appended", nrow(new_rows), "meaning units for",
    dplyr::n_distinct(new_rows$CASE), "participants.\n")
