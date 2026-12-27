# The A305 theme "Space/scalability" mixed two topics (27 Dec 2026):
#   how much space a design needs in a paper or figure -> renamed "Space on the page" (6 rows)
#   too much drawn inside one map                      -> new theme "Visual clutter" (5 rows, four
#                                                         of them from other themes)
# Two rows did not follow the coding rules:
#   CASE 324, "Other plots add bloat": coded to General bivariates, but means designs other than
#     the bivariate maps, and not which ones -> removed
#   CASE 870, "contain too much noise": about the bivariate maps in general -> General bivariates
# Wording and intensity stay as coded. Run from the project directory, after
# recode_a305_color_blindness.R; it stops when a row is not found as listed (for example, when
# it was already run).
path <- file.path("data", "a305_content_analysis.xlsx")
sheet <- "A305 content analysis"

space <- "Space on the page"
clutter <- "Visual clutter"
general <- "General bivariates"
recode <- tibble::tribble(
  ~CASE, ~Visualization, ~start, ~old, ~new, ~new_visualization,
  183, "Bivariate range", "the most useful if limited by figure number", "Space/scalability", space, NA,
  183, "Confidence interval", "overdensity of figures", "Space/scalability", space, NA,
  213, "Confidence interval", "have the mean a bit larger", "Space/scalability", space, NA,
  625, "Confidence interval", "can become very busy", "Space/scalability", space, NA,
  686, "Marker size", "a concise single plot", "Space/scalability", space, NA,
  835, "Basic", "does not feel overwhelming", "Space/scalability", space, NA,
  1083, "Marker size", "would probably look very cluttered", "Space/scalability", clutter, NA,
  701, "Marker size", "visually crowded", "Aesthetics", clutter, NA,
  1481, "Marker size", "the plot looks a bit busy", "Information integration", clutter, NA,
  625, general, "visually busy", "Reading effort", clutter, NA,
  870, "Bivariate range", "contain too much noise", "Reading effort", clutter, general,
  324, general, "Other plots add bloat", "Space/scalability", NA, NA  # removed
)

before <- readxl::read_xlsx(path, sheet = sheet, col_types = "text")
row <- mapply(function(case, vis, start, old) {
  hit <- which(before$CASE == as.character(case) & before$Visualization == vis &
    startsWith(before$`Meaning unit`, paste0('("', start)) & before$Theme == old)
  if (length(hit) != 1L) stop("Not found exactly once: CASE ", case, ", ", vis, ", ", start)
  hit
}, recode$CASE, recode$Visualization, recode$start, recode$old)
stopifnot(all(which(before$Theme == "Space/scalability") %in% row))

expected <- before
expected$Theme[row] <- recode$new
moved <- !is.na(recode$new_visualization)
expected$Visualization[row[moved]] <- recode$new_visualization[moved]
expected <- expected[!is.na(expected$Theme), ]

# Write the changed columns' cells, shifting the rows below the removed one up. CASE keeps its
# cell type (number or text).
workbook <- openxlsx::loadWorkbook(path)
values <- as.data.frame(expected)
if (is.numeric(readxl::read_xlsx(path, sheet = sheet)$CASE)) values$CASE <- as.numeric(values$CASE)
openxlsx::writeData(workbook, sheet, values, startRow = 2, colNames = FALSE)
last <- nrow(before) + 1L
openxlsx::deleteData(workbook, sheet, cols = seq_along(before), rows = last, gridExpand = TRUE)
workbook$tables <- gsub(paste0("(ref=\"A1:[A-Z]+)", last, "\""), paste0("\\1", last - 1L, "\""),
                        workbook$tables)
openxlsx::saveWorkbook(workbook, path, overwrite = TRUE)

after <- readxl::read_xlsx(path, sheet = sheet, col_types = "text")
stopifnot(identical(after, expected))
cat("Recoded", sum(!is.na(recode$new)), "rows, removed", sum(is.na(recode$new)), "row.\n")
