# Audit of all A305 codes against the final codebook (27 Dec 2026). Every full response was read
# again next to its codes. Run from the project directory, after recode_a305_case_381.R; it stops
# when a row is not found as listed (for example, when it was already run).
path <- file.path("data", "a305_content_analysis.xlsx")
sheet <- "A305 content analysis"
general <- "General bivariates"

before <- readxl::read_xlsx(path, sheet = sheet, col_types = "text")
coded <- before
find_row <- function(case, text) {
  hit <- which(coded$CASE == as.character(case) & grepl(text, coded$`Meaning unit`, fixed = TRUE))
  if (length(hit) != 1L) stop("Not found exactly once: CASE ", case, ", ", text)
  hit
}

# 1. The response names neither bivariate map (rule 4), but the unit was coded to one of them.
to_general <- tibble::tribble(
  ~CASE, ~text,
  224, "too confusing and not colorblind friendly",
  229, "rich in information", 229, "difficult at first to interpret", 229, "a few exposures",
  231, "very hard to parse", 231, "impossible to parse for a color blind person",
  493, "helpful to distinguish SNR",
  625, "difficult for viewers with color blindness", 625, "may not reproduce well in grayscale",
  686, "really hard to parse",
  701, "too granular to be able to interpret",
  835, "too colorful", 835, "not red-green color blindness",
  848, "one of the most accurate", 848, "not immediate",
  870, "contain a lot of useful information",
  983, "completely forgot how to interpret"
)
for (i in seq_len(nrow(to_general))) {
  coded$Visualization[find_row(to_general$CASE[i], to_general$text[i])] <- general
}

# 2. Theme that fits the comment better.
to_theme <- tibble::tribble(
  ~CASE, ~text, ~new,
  610, "hard to understand voltage", "Voltage and SE both visible",
  3051, "clear and easily understandable representation", "Easy to understand",
  588, "somewhat messy", "Visual clutter",
  2615, "look like such a mess", "Visual clutter"
)
for (i in seq_len(nrow(to_theme))) {
  coded$Theme[find_row(to_theme$CASE[i], to_theme$text[i])] <- to_theme$new[i]
}

# 3. Two reasons in one unit: split (the second half is added below).
coded$`Meaning unit`[find_row(224, "too confusing and not colorblind friendly")] <-
    '("not colorblind friendly")'
coded$`Meaning unit`[find_row(679, "a bit messy and may occlude voltage colors")] <-
  '("may occlude voltage colors")'

# 4. Removed.
remove <- tibble::tribble(
  ~CASE, ~text,
  528, "similar information and cleaner",   # about the participant's own plots
  213, "have the mean a bit larger",        # a suggestion, not an evaluation (rule 8)
  852, "not working throughout",            # a technical problem in the browser
  # The response does not say which design it means (rule 9):
  214, "adding more color adds complexity",
  249, "a bit time-consuming",
  745, "in a single color", 745, "quick to determine which region",
  1014, "Odd color conventions",
  1496, "visualisations generally helpful", 1496, "consistent spatial layouts"
)
coded <- coded[-mapply(find_row, remove$CASE, remove$text), ]

# 5. Evaluations that had not been coded.
added <- tibble::tribble(
  ~CASE, ~Visualization, ~`Meaning unit`, ~Theme, ~`Evaluation intensity`,
  "224", general, "colors ... too confusing", "Colors easy to read", "-2",
  "283", general, "searching for the areas with the highest/lowest snr", "SNR visibility", "+1",
  "283", "Adjacent", "the other three are so good", "Preference", "+2",
  "283", "Confidence interval", "the other three are so good", "Preference", "+2",
  "283", "Animation", "the other three are so good", "Preference", "+2",
  "408", "Basic", "I would prefer Basic topoplot > Hypothetical outcome plot > Confidence interval plot", "Preference", "+2",
  "408", "Animation", "I would prefer Basic topoplot > Hypothetical outcome plot > Confidence interval plot", "Preference", "+1",
  "408", "Confidence interval", "I would prefer Basic topoplot > Hypothetical outcome plot > Confidence interval plot", "Preference", "+1",
  "545", general, "allow to identify regions with high SNR", "SNR visibility", "+1",
  "545", general, "very hard to understand the underlying topography", "Voltage and SE both visible", "-2",
  "588", general, "generally informative", "Enough information", "+1",
  "588", "Bivariate range", "more intuitive", "Easy to understand", "+1",
  "588", "Marker size", "somewhat confusing to mark the information to receive less weighting", "Confusing scale direction", "-1",
  "679", "Bivariate corner", "the different color hues are sometimes not easy to decipher", "Colors easy to read", "-1",
    "679", "Marker size", "a bit messy", "Visual clutter", "-1",
  "701", "Adjacent", "prefer the Adjacent & CI plots", "Preference", "+1",
  "701", "Confidence interval", "prefer the Adjacent & CI plots", "Preference", "+1",
  "835", "Basic", "I genuinely prefer basic topoplot", "Preference", "+2",
  "835", "Animation", "I like both basic and hypothetical outcome plot", "Preference", "+1"
)
added$`Meaning unit` <- paste0('("', added$`Meaning unit`, '")')
coded <- rbind(coded, added[names(coded)])
coded <- coded[order(as.numeric(coded$CASE)), ]  # stable: new rows last within a participant
stopifnot(!anyNA(coded), !anyDuplicated(coded))

workbook <- openxlsx::loadWorkbook(path)
values <- as.data.frame(coded)
values$CASE <- as.numeric(values$CASE)
openxlsx::writeData(workbook, sheet, values, startRow = 2, colNames = FALSE)
workbook$tables <- gsub("ref=\"A1:E[0-9]+\"", paste0("ref=\"A1:E", nrow(coded) + 1L, "\""),
                        workbook$tables)
openxlsx::saveWorkbook(workbook, path, overwrite = TRUE)

after <- readxl::read_xlsx(path, sheet = sheet, col_types = "text")
stopifnot(all.equal(as.data.frame(after), as.data.frame(coded), check.attributes = FALSE))
cat("Rows:", nrow(before), "->", nrow(after), "\n")
