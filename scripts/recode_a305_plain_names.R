# Three vague A305 themes get plain names (27 Dec 2026):
#   Interpretability -> Easy to understand
#   Informativeness  -> Enough information
#   Task suitability -> Usefulness (now also covers usefulness in general)
# Three "Informativeness" rows only say that a design is useful or helpful and move to
# "Usefulness". Only `Theme` changes. Run from the project directory, after
# recode_a305_voltage_se.R; it stops when it was already run.
path <- file.path("data", "a305_content_analysis.xlsx")
sheet <- "A305 content analysis"
new_names <- c(
  Interpretability = "Easy to understand",
  Informativeness = "Enough information",
  `Task suitability` = "Usefulness"
)
useful <- tibble::tribble(
  ~CASE, ~Visualization, ~unit,
  "183", "Marker size", '("maybe useful")',
  "528", "Marker size", '("helpful")',
  "1496", "General bivariates", '("voltage and standard error visualisations generally helpful")'
)

before <- readxl::read_xlsx(path, sheet = sheet, col_types = "text")
row <- which(before$Theme %in% names(new_names))
moved <- mapply(function(case, vis, unit) {
  hit <- which(before$CASE == case & before$Visualization == vis &
    before$`Meaning unit` == unit & before$Theme == "Informativeness")
  if (length(hit) != 1L) stop("Not found exactly once: CASE ", case, ", ", unit)
  hit
}, useful$CASE, useful$Visualization, useful$unit)

expected <- before
expected$Theme[row] <- unname(new_names[before$Theme[row]])
expected$Theme[moved] <- "Usefulness"

workbook <- openxlsx::loadWorkbook(path)
openxlsx::writeData(workbook, sheet, expected$Theme, startCol = match("Theme", names(before)),
                    startRow = 2, colNames = FALSE)
openxlsx::saveWorkbook(workbook, path, overwrite = TRUE)

after <- readxl::read_xlsx(path, sheet = sheet, col_types = "text")
stopifnot(identical(after, expected))
cat("Renamed", length(row) - length(moved), "rows, moved", length(moved), "rows.\n")
