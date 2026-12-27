# CASE 1157 (27 Dec 2026): "The bivariate color plots hold too much and overlapping information,
# which makes it less intuitive and harder to digest" is about the bivariate maps in general, but
# its two units were coded to Bivariate corner and Bivariate range. Both are now General
# bivariates (rule 4 of the coding prompt). Only `Visualization` changes. Run from the project
# directory, after recode_a305_plain_names.R; it stops when it was already run.
path <- file.path("data", "a305_content_analysis.xlsx")
sheet <- "A305 content analysis"

before <- readxl::read_xlsx(path, sheet = sheet, col_types = "text")
row <- which(before$CASE == "1157" & before$Visualization %in% c("Bivariate corner", "Bivariate range"))
stopifnot(length(row) == 2L)

workbook <- openxlsx::loadWorkbook(path)
for (i in row) {
  openxlsx::writeData(workbook, sheet, "General bivariates",
                      startCol = match("Visualization", names(before)), startRow = i + 1L,
                      colNames = FALSE)
}
openxlsx::saveWorkbook(workbook, path, overwrite = TRUE)

expected <- before
expected$Visualization[row] <- "General bivariates"
after <- readxl::read_xlsx(path, sheet = sheet, col_types = "text")
stopifnot(identical(after, expected))
cat("Recoded 2 rows.\n")
