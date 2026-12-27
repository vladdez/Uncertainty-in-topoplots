# The A305 theme "Wrong scale direction" is renamed "Confusing scale direction" (27 Dec 2026):
# participants called the direction counterintuitive or confusing; "wrong" was our word. No row
# moves. Run from the project directory, after recode_a305_reasons.R; it stops when it was
# already run.
path <- file.path("data", "a305_content_analysis.xlsx")
sheet <- "A305 content analysis"

before <- readxl::read_xlsx(path, sheet = sheet, col_types = "text")
row <- which(before$Theme == "Wrong scale direction")
stopifnot(length(row) > 0L)
expected <- before
expected$Theme[row] <- "Confusing scale direction"

workbook <- openxlsx::loadWorkbook(path)
openxlsx::writeData(workbook, sheet, expected$Theme, startCol = match("Theme", names(before)),
                    startRow = 2, colNames = FALSE)
openxlsx::saveWorkbook(workbook, path, overwrite = TRUE)

after <- readxl::read_xlsx(path, sheet = sheet, col_types = "text")
stopifnot(identical(after, expected))
cat("Renamed", length(row), "rows.\n")
