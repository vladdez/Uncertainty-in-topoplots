# Two themes added to the A305 codebook after the first coding (26 Dec 2026), because the
# fixed codebook had no place for two recurring reasons behind the ratings:
#   Mistaken for time course - the animation is mistaken for voltage changing over time
#   Wrong scale direction    - the uncertainty scale should run the other way
# This script moves the matching meaning units to them. Only `Theme` changes; wording,
# visualization and intensity stay as coded. Run from the project directory; it stops when a
# row is not found with its old theme (for example, when it was already run).
path <- file.path("data", "a305_content_analysis.xlsx")
sheet <- "A305 content analysis"

time <- "Mistaken for time course"
direction <- "Wrong scale direction"
recode <- tibble::tribble(
  ~CASE, ~Visualization, ~start, ~old, ~new,
  609, "Animation", "movies like this are typically used", "Interpretability", time,
  686, "Animation", "temporal order could be misleading", "Interpretability", time,
  790, "Animation", "intuitive interpretation is changes over time", "Interpretability", time,
  1481, "Animation", "easily confused with information varying over time", "Interpretability", time,
  2700, "Animation", "looks like a time-course at first notice", "Interpretability", time,
  244, "Uncertainty markers", "counterintuitive that the most salient", "Interpretability", direction,
  324, "Uncertainty markers", "larger means less relevant", "Interpretability", direction,
  686, "Uncertainty markers", "the marker scale should be reversed", "Legend/color mapping", direction,
  1782, "Uncertainty markers", "Intuitively I would want to see the opposite", "Interpretability", direction,
  2313, "Uncertainty markers", "also distracting because a high SE", "Information integration", direction,
  2313, "Adjacent", "also distracting because a high SE", "Information integration", direction,
  381, "Adjacent", "inverting the SE colormap", "Legend/color mapping", direction
)

before <- readxl::read_xlsx(path, sheet = sheet, col_types = "text")
row <- mapply(function(case, vis, start, old) {
  hit <- which(before$CASE == as.character(case) & before$Visualization == vis &
    startsWith(before$`Meaning unit`, paste0('("', start)) & before$Theme == old)
  if (length(hit) != 1L) stop("Not found exactly once: CASE ", case, ", ", vis, ", ", start)
  hit
}, recode$CASE, recode$Visualization, recode$start, recode$old)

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
