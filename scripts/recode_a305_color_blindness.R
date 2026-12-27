# The A305 theme "Accessibility" was too vague (27 Dec 2026). Read in the full responses, its
# ten rows meant two things:
#   color blindness (7 rows)       -> theme renamed to "Color blindness accessibility"
#   easy or hard to understand (3) -> moved to "Interpretability"
# Only `Theme` changes; wording, visualization and intensity stay as coded. Run from the
# project directory; it stops when a row is not found with its old theme (for example, when it
# was already run).
path <- file.path("data", "a305_content_analysis.xlsx")
sheet <- "A305 content analysis"

old <- "Accessibility"
color <- "Color blindness accessibility"
understand <- "Interpretability"
recode <- tibble::tribble(
  ~CASE, ~Visualization, ~start, ~new,
  224, "Bivariate corner", "too confusing and not colorblind friendly", color,
  231, "Bivariate corner", "impossible to parse for a color blind person", color,
  324, "Bivariate range", "Is it colorblind friendly?", color,
  625, "Bivariate corner", "difficult for viewers with color blindness", color,
  835, "Bivariate range", "not red-green color blindness", color,
  # "very confusing, and I have concerns about accessibility"; range: "as above". Does not name
  # color blindness; kept here by the author's decision.
  610, "Bivariate corner", "concerns about accessibility", color,
  610, "Bivariate range", "as above", color,
  # "... the corner version I find difficult to interpret"
  679, "Adjacent", "more accessible than bivariate plots", understand,
  679, "Confidence interval", "more accessible than bivariate plots", understand,
  2673, "Marker size", "accessible and intuitive means", understand
)

before <- readxl::read_xlsx(path, sheet = sheet, col_types = "text")
row <- mapply(function(case, vis, start) {
  hit <- which(before$CASE == as.character(case) & before$Visualization == vis &
    startsWith(before$`Meaning unit`, paste0('("', start)) & before$Theme == old)
  if (length(hit) != 1L) stop("Not found exactly once: CASE ", case, ", ", vis, ", ", start)
  hit
}, recode$CASE, recode$Visualization, recode$start)
stopifnot(setequal(row, which(before$Theme == old)))

workbook <- openxlsx::loadWorkbook(path)
column <- match("Theme", names(before))
for (i in seq_along(row)) {
  openxlsx::writeData(workbook, sheet, recode$new[i], startCol = column,
                      startRow = row[i] + 1L, colNames = FALSE)
}
openxlsx::saveWorkbook(workbook, path, overwrite = TRUE)

expected <- before
expected$Theme[row] <- recode$new
after <- readxl::read_xlsx(path, sheet = sheet, col_types = "text")
stopifnot(identical(after, expected))
cat("Recoded", length(row), "rows.\n")
