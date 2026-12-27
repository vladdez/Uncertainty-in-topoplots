# The A305 theme "Legend/color mapping" is renamed "Clear colors" (27 Dec 2026): its comments are
# about whether the colors, with their legend, are easy to read. No row moves. Run from the
# project directory, after recode_a305_case_1157.R; it stops when it was already run.
path <- file.path("data", "a305_content_analysis.xlsx")
sheet <- "A305 content analysis"

before <- readxl::read_xlsx(path, sheet = sheet, col_types = "text")
row <- which(before$Theme == "Legend/color mapping")
stopifnot(length(row) > 0L)
expected <- before
expected$Theme[row] <- "Clear colors"

workbook <- openxlsx::loadWorkbook(path)
openxlsx::writeData(workbook, sheet, expected$Theme, startCol = match("Theme", names(before)),
                    startRow = 2, colNames = FALSE)
openxlsx::saveWorkbook(workbook, path, overwrite = TRUE)

after <- readxl::read_xlsx(path, sheet = sheet, col_types = "text")
stopifnot(identical(after, expected))
cat("Renamed", length(row), "rows.\n")
