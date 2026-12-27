# A clearer criterion for the A305 themes (27 Dec 2026): does the comment say why a design is easy
# or hard? If it names a reason, the reason is coded (colors, clutter, ...). "Easy to understand"
# and "Reading effort" are for comments without a reason. "Clear colors" becomes "Colors easy to
# read". Only `Theme` changes. Run from the project directory, after
# recode_a305_clear_colors.R; it stops when a row is not found as listed (for example, when it was
# already run).
path <- file.path("data", "a305_content_analysis.xlsx")
sheet <- "A305 content analysis"

colors <- "Colors easy to read"
recode <- tibble::tribble(
  ~CASE, ~text, ~old, ~new,
  2819, "too many colors", "Easy to understand", colors,
  2615, "stare at the legend", "Reading effort", colors,
  493, "too colorful, requiring more time", "Reading effort", colors,
  214, "adding more color adds complexity", "Reading effort", colors,
  3051, "referring back to the legend", "Reading effort", colors,
  724, "too many overlapping shapes", "Easy to understand", "Visual clutter",
  # Not about reading the colors:
  1268, "I prefer the more flashy colors", "Clear colors", "Preference",
  835, "hard to see if there is really dark color", "Clear colors", "Voltage and SE both visible",
  745, "clearly showed voltage and range in a single color", "Clear colors", "Voltage and SE both visible"
)

before <- readxl::read_xlsx(path, sheet = sheet, col_types = "text")
row <- mapply(function(case, text, old) {
  hit <- which(before$CASE == as.character(case) & before$Theme == old &
    grepl(text, before$`Meaning unit`, fixed = TRUE))
  if (length(hit) != 1L) stop("Not found exactly once: CASE ", case, ", ", text)
  hit
}, recode$CASE, recode$text, recode$old)

expected <- before
expected$Theme[expected$Theme == "Clear colors"] <- colors
expected$Theme[row] <- recode$new

workbook <- openxlsx::loadWorkbook(path)
openxlsx::writeData(workbook, sheet, expected$Theme, startCol = match("Theme", names(before)),
                    startRow = 2, colNames = FALSE)
openxlsx::saveWorkbook(workbook, path, overwrite = TRUE)

after <- readxl::read_xlsx(path, sheet = sheet, col_types = "text")
stopifnot(identical(after, expected))
cat("Moved", length(row), "rows;", sum(after$Theme == colors), "rows in", colors, "\n")
