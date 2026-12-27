# CASE 381 (27 Dec 2026): "inverting the SE colormap feels like something that could be helpful"
# asks to change the direction of the SE scale in adjacent plots, so it is mild criticism.
# Intensity +1 -> -1 (author's decision). Run from the project directory, after
# recode_a305_scale_direction.R; it stops when it was already run.
path <- file.path("data", "a305_content_analysis.xlsx")
sheet <- "A305 content analysis"

before <- readxl::read_xlsx(path, sheet = sheet, col_types = "text")
row <- which(before$CASE == "381" & before$Theme == "Confusing scale direction" &
  before$`Evaluation intensity` == "+1")
stopifnot(length(row) == 1L)

workbook <- openxlsx::loadWorkbook(path)
openxlsx::writeData(workbook, sheet, "-1", startCol = match("Evaluation intensity", names(before)),
                    startRow = row + 1L, colNames = FALSE)
openxlsx::saveWorkbook(workbook, path, overwrite = TRUE)

expected <- before
expected$`Evaluation intensity`[row] <- "-1"
after <- readxl::read_xlsx(path, sheet = sheet, col_types = "text")
stopifnot(identical(after, expected))
cat("Recoded 1 row.\n")
