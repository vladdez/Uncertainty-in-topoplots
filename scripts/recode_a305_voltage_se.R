# The A305 theme "Information integration" is renamed "Voltage and SE both visible" (27 Dec
# 2026), because the old name did not say what is good or bad: both values can be seen, or one
# hides the other. One row (CASE 1157, "too much and overlapping information") is about too much
# in one map and moves to "Visual clutter". Only `Theme` changes. Run from the project
# directory, after recode_a305_space_clutter.R; it stops when it was already run.
path <- file.path("data", "a305_content_analysis.xlsx")
sheet <- "A305 content analysis"
old <- "Information integration"

before <- readxl::read_xlsx(path, sheet = sheet, col_types = "text")
row <- which(before$Theme == old)
clutter <- which(before$CASE == "1157" & before$Theme == old &
  startsWith(before$`Meaning unit`, '("too much and overlapping information'))
if (length(clutter) != 1L) stop("CASE 1157 not found exactly once; was the script already run?")

expected <- before
expected$Theme[row] <- "Voltage and SE both visible"
expected$Theme[clutter] <- "Visual clutter"

workbook <- openxlsx::loadWorkbook(path)
for (i in row) {
  openxlsx::writeData(workbook, sheet, expected$Theme[i], startCol = match("Theme", names(before)),
                      startRow = i + 1L, colNames = FALSE)
}
openxlsx::saveWorkbook(workbook, path, overwrite = TRUE)

after <- readxl::read_xlsx(path, sheet = sheet, col_types = "text")
stopifnot(identical(after, expected))
cat("Renamed", length(row) - 1L, "rows, moved 1 row.\n")
