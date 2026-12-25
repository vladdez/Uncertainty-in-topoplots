# Figure: is it better to show a value and its uncertainty in two maps (juxtaposed) or in
# one map (superimposed)? Supplement figure fig:lit-layout (16 Dec 2026).
#   Rscript scripts/literature_layout_figure.R
# Output: figures/print/literature_layout_figure.pdf (full width, 504 pt).
#
# Data: data/literature_layout.csv, one line per result; quotes and reasons for every line:
# llm-wiki/claim-audits/table-layout.md (same L numbers).
# - One row = one task of a study, one dot = one result. Empty box = the study had no such
#   task. A task asked once about the value and once about the uncertainty is one row.
# - The place of a dot in the column shows the better layout: left = two maps, middle = no
#   difference, right = one map (same order as the columns Juxtaposed, Superimposed).
#   All dots are gray: orange and blue belong to the symbols of the two layouts (16 Dec).
# - Filled = significance test of exactly this pair (evidence "test"); open = no test of
#   this pair: one test across more designs, each design tested only against a third one
#   ("indirect"), or only numbers or words ("descriptive").
# - Task performance only (decision of 17 Dec). Everything people rated has its own figure:
#   literature_ratings_figure.R, data/literature_ratings.csv. Response times are in the data
#   but not in the figure. Kubicek & Sasinka 2011 therefore has one open dot: its accuracy
#   for finding a place by value and uncertainty (L20), not tested (added later on 17 Dec).
# - Experiments of one paper stand below each other without their numbers: the task says what
#   is different (decision of 16 Dec). Experiments without this comparison are left out:
#   Correll E2; Olson E1, E3 (open question, not scored) and E4 (ratings, see above).
# - Wainer E2 repeated E1 with eight of its participants; only the last of five rounds was
#   without the legend. The figure shows that round (L44). The paper tested all five rounds
#   together, so we tested the round from the errors of each participant in its Table 5. The
#   last row of that table is a misprint; its values come from Tables 7 and 8 (17 Dec).
# - MacEachren compared the map pair with texture and with merged colors. A result for both
#   stands in the rows of both. Filled only where the paper says which pair differs (17 Dec).
#   Retchless compared it with 8 styles; styles with the same results share a row.
# - Left out: Zhao & Berger 2026 (samples side by side vs HOP; decision of 16 Dec).
source("scripts/analysis_setup.R")

res <- read.csv(project_path("data", "literature_layout.csv"), encoding = "UTF-8",
                colClasses = c(n = "integer"))
res <- res[res$measure != "time", ]
performance <- c("accuracy", "agreement", "answers", "blank responses", "errors", "mismatch",
                 "proportion wrong", "rank error")
stopifnot(setequal(res$measure, performance))
# Precedents have no uncertainty, so all their results stand in the first column (16 Dec),
# under a title of their own, "All tasks" (25 Dec). In the data, "both" means both variables for them.
res$task_group[res$group == "precedent"] <- "value"
# No footnote marks in the figure: the notes stand in its caption, at the citations
# (supplement.typ; 17 Dec).

# Task labels (17 Dec): report = people got a point, a
# region or the whole map and said what is shown there; locate = the reverse. Point = one spot
# with one value (also a small area with one color), region = an area with many values. "Data" = value or uncertainty, the column says which.
# Studies by year, one row per task. kind = part of superimposed_type, checked below. value,
# uncertainty, both = the L number of the result in that column. Empty "two" or "one" = same
# as in the row above. "one" uses the row names of Figures S3 and S4, which Table S3 explains
# (25 Dec 2026). Long names go on in the next row: "one smaller", "the legend", "bounds",
# "or of their outlines".
rows <- read.csv(encoding = "UTF-8", na.strings = "", strip.white = TRUE, text = "
group,kind,two,one,task,value,uncertainty,both
uncertainty,overlay,\"Two maps,\",Hatching,Report data for given point,L1,L4,
uncertainty,overlay,one smaller,,Compare two regions,,L5,
uncertainty,overlay,,,Locate extreme region,L46,L6,
uncertainty,color,,Bivariate map (discrete),Report data for given point,L1,L4,
uncertainty,color,,,Compare two regions,,L5,
uncertainty,color,,,Locate extreme region,L46,L6,
uncertainty,symbol,Small map in,Lightness of markers,Locate extremes from memory,L10,L11,
uncertainty,symbol,the legend,or of their outlines,Report data from memory,L12,L13,
uncertainty,color,Two maps,Bivariate map (continuous),Locate given data,,,L20
uncertainty,overlay,Two maps,Pattern fading,Locate maximum,L14,,
uncertainty,overlay,,,Compare two points,,,L15
uncertainty,overlay,,,Rank five points,,,L16
uncertainty,overlay,Two maps,Contour thickness,Make a decision,,,L21
uncertainty,overlay,\"Two maps,\",Pattern density,Rank seven regions,L24,L26,
uncertainty,overlay,one smaller,\"Spots, marker size\",Rank seven regions,L52,L26,
uncertainty,color,,2 bivariate maps,Rank seven regions,L23,L25,
uncertainty,color,,3 other bivariate maps,Rank seven regions,L51,L25,
uncertainty,color,Two maps,\"Bivariate maps, VSUP\",Locate given data,,,L27
uncertainty,symbol,Two maps,Rings: mean ± SD,Rank five points,L70,L71,
uncertainty,symbol,,,Report data for given point,L72,L73,
uncertainty,color,Two maps,Transparency of areas,Report data for given point,L28,L29,
uncertainty,color,,,Locate given data,,,L30
uncertainty,color,,,Compare two points,,,L31
uncertainty,color,Lower and upper,Transparency of areas,Report data for given point,L32,L33,
uncertainty,color,bounds,,Locate given data,,,L34
uncertainty,color,,,Compare two points,,,L35
precedent,color,Two maps,Bivariate map (discrete),Report both variables at point,L38,,
precedent,color,,,Report both without legend,L44,,
precedent,color,Two maps,Bivariate map (discrete),Compare relationship strength,L40,,
precedent,color,Two maps,Bivariate map (discrete),Report data for given point,L47,,
precedent,color,,,Report data for given region,L48,,
precedent,color,,,Report data for whole map,L41,,
precedent,color,,,Report relationship at point,L49,,
precedent,color,,,Report relationship in region,L50,,
precedent,color,,,Report relationship on map,L42,,")
groups <- c(uncertainty = "1. Uncertainty studies: a value and its uncertainty",
            precedent = "2. Precedents: two variables, no uncertainty")
tasks <- c(value = "Value only", uncertainty = "Uncertainty only", both = "Both together")

## Results of each row --------------------------------------------------------
rows$row <- seq_len(nrow(rows))
marks <- do.call(rbind, lapply(names(tasks), function(g) {
  r <- rows[!is.na(rows[[g]]), ]
  hit <- match(r[[g]], res$id)
  stopifnot(!is.na(hit), res$task_group[hit] == g)
  cbind(row = r$row, res[hit, ])
}))
stopifnot(setequal(marks$id, res$id))  # every result is drawn
meta <- marks[match(rows$row, marks$row), ]
# A row holds one study only, and a combined map of the right kind.
stopifnot(tapply(paste(marks$key, marks$study), marks$row, function(x) length(unique(x))) == 1)
stopifnot(mapply(grepl, rows$kind[marks$row], marks$superimposed_type))
paper <- paste(rows$group, meta$key)
rows$first <- !duplicated(paper)
rows$paper <- ifelse(rows$first, paste0(meta$paper, " (", meta$year, ")"), "")
# N again only where a later experiment of the paper had another number of participants.
rows$n <- ifelse(rows$first | meta$n != c(NA, head(meta$n, -1)), meta$n, NA)
rows$key <- meta$key
rows$study <- meta$study
marks$slot <- match(marks$better, c("juxtaposed", "no_difference", "superimposed"))
marks$tested <- marks$evidence == "test"

## Layout in points ------------------------------------------------------------
full <- print_width[["full"]] * 72
line <- 10  # as in Figure S2; the figure, its caption and five footnotes fill one page
slot_w <- 16.2
panel_gap <- 3.5
panel_w <- 3 * slot_w
x_left <- 5  # padding: text starts here, the lines run over the full width
x_two <- 91.5
x_one <- 150
x_task <- 237.5
x_n <- full - 3 * panel_w - 2 * panel_gap - 3
x_panel <- full - 3 * panel_w - 2 * panel_gap +
  (seq_along(tasks) - 1) * (panel_w + panel_gap)
names(x_panel) <- names(tasks)
top <- 42
first <- !duplicated(rows$group)
# Every group has a title line; small gaps above it and between two studies. A task name on
# two lines gets half of the extra space above and half below.
rows$task <- gsub("\\n", "\n", rows$task, fixed = TRUE)
extra <- 6.5 * grepl("\n", rows$task)
rows$y <- top + line * (rows$row + cumsum(first) - 1) + 4 * (cumsum(first) - 1) +
  2.5 * cumsum(rows$first & !first) + cumsum(extra) - extra / 2
# Two sum rows: below the uncertainty studies and below the precedents.
rows$part <- ifelse(rows$group == "precedent", "precedents", "uncertainty studies")
sum_gap <- line + 5
rows$y <- rows$y + ifelse(rows$part == "precedents", sum_gap, 0)
y_sum <- tapply(rows$y, rows$part, max) + sum_gap
heads <- data.frame(y = rows$y[first] - line, label = unname(groups[rows$group[first]]))
y_key <- max(y_sum) + line + 10
bottom <- y_key + line / 2 + 1

marks$y <- rows$y[marks$row]
marks$x <- x_panel[marks$task_group] + (marks$slot - 0.5) * slot_w
stopifnot(!duplicated(marks[c("row", "task_group")]))  # one dot per cell

# Sum rows: significant wins of each layout = filled dots in the left and right boxes, as
# drawn; "no difference" is not summed (16 Dec). They count comparisons, not studies: a
# result that stands in two rows (MacEachren L5, Retchless L25) counts twice. No number where
# the studies had no such task.
marks$part <- rows$part[marks$row]
wins <- marks[marks$tested & marks$slot != 2, ]
sums <- unique(marks[c("part", "task_group")])
sums <- rbind(cbind(sums, slot = 1), cbind(sums, slot = 3))
sums$wins <- mapply(function(p, g, s) {
  sum(wins$part == p & wins$task_group == g & wins$slot == s)
}, sums$part, sums$task_group, sums$slot)
stopifnot(sum(sums$wins) == nrow(wins))
sums$x <- x_panel[sums$task_group] + (sums$slot - 0.5) * slot_w
sums$y <- y_sum[sums$part]

ink <- "grey35"
marks$fill <- ifelse(marks$tested, ink, "white")

## Drawing -----------------------------------------------------------------------
txt <- print_text$small / .pt
lab <- function(x, y, label, ..., family = "Lato") {
  annotate("text", x = x, y = y, label = label, size = txt, family = family, ...)
}
point <- function(x, y, open = FALSE) {
  annotate("point", x = x, y = y, shape = 21, size = 1.75, stroke = 0.6, colour = ink,
           fill = if (open) "white" else ink)
}
column <- function(x, label, hjust = 0) {
  keep <- !is.na(label) & label != ""
  # The downloaded Lato lacks the caron in Kubicek's name (as in literature_split_figures.R).
  lapply(split(which(keep), grepl("\u010d", label[keep], fixed = TRUE)), function(i) {
    lab(x, rows$y[i], label[i], hjust = hjust, colour = "grey15", lineheight = 0.95,
        family = if (grepl("\u010d", label[i[1]], fixed = TRUE)) "Arial" else "Lato")
  })
}
# Symbols of the two layouts; orange and blue = the two variables. Superimposed: both in one
# map. Juxtaposed: one map each. x = center.
map_w <- 7
map_h <- 6.6
vars <- c("#D1660A", "#2166AC")
one_map <- function(x, y) {
  l <- x - map_w / 2; r <- x + map_w / 2; u <- y - map_h / 2; d <- y + map_h / 2
  list(annotate("polygon", x = c(l, r, l), y = c(u, u, d), fill = vars[1]),
       annotate("polygon", x = c(r, r, l), y = c(u, d, d), fill = vars[2]))
}
two_maps <- function(x, y) {
  l <- x + c(-1, 1) * (map_w + 1.2) / 2 - map_w / 2
  list(annotate("rect", xmin = l, xmax = l + map_w, ymin = y - map_h / 2,
                ymax = y + map_h / 2, fill = vars))
}
y_head <- top - 15.5
# Key: width of each mark and label in points, equal gaps. The two kinds of dots
# stand at the right edge. Keep the default resolution in string_width: it matches the PDF (a higher one gives
# widths that are too small, and the last label is cut off).
text_w <- function(x) {
  systemfonts::string_width(x, family = "Lato", size = print_text$small)
}
key <- data.frame(label = c("Juxtaposed better", "No difference", "Superimposed better",
                            "With statistical test", "Without statistical test"))
key$mark <- c(2 * map_w + 1.2, text_w("n.d."), map_w, 5.5, 5.5)
key_pad <- 4
key_gap <- 12
key$x <- cumsum(c(x_left, head(key$mark + key_pad + text_w(key$label) + key_gap, -1)))
dots <- 4:5
key$x[dots] <- key$x[dots] + full - 2 - (key$x[5] + key$mark[5] + key_pad + text_w(key$label[5]))
stopifnot(key$x[4] > key$x[3] + key$mark[3] + key_pad + text_w(key$label[3]) + 6)
panels <- expand.grid(slot = 1:3, task = names(tasks), row = rows$row)
# Precedents have no uncertainty: no boxes in the other two columns (16 Dec).
panels <- panels[rows$group[panels$row] != "precedent" | panels$task == "value", ]
panels$x <- x_panel[panels$task] + (panels$slot - 1) * slot_w
panels$y <- rows$y[panels$row]

fig <- ggplot() +
  # Three boxes of the same size in every column: two maps, no difference, one map.
  geom_rect(data = panels, aes(xmin = x + 0.4, xmax = x + slot_w - 0.4,
                               ymin = y - line / 2 + 0.4, ymax = y + line / 2 - 0.4),
            fill = "grey94") +
  annotate("segment", x = 0, xend = full, y = heads$y - line / 2 - 1.5, colour = "grey75",
           linewidth = 0.3) +
  geom_text(data = heads, aes(x_left, y, label = label), hjust = 0, size = txt, family = "Lato",
            fontface = "bold") +
  column(x_left, rows$paper) +
  column(x_two, rows$two) + column(x_one, rows$one) + column(x_task, rows$task) +
  column(x_n, as.character(rows$n), 1) +
  geom_point(data = marks, aes(x, y, fill = fill), shape = 21, size = 1.75, stroke = 0.6,
             colour = ink) +
  scale_fill_identity() +
  # Sums.
  annotate("segment", x = 0, xend = full, y = y_sum - line / 2 - 1.5, colour = "grey75",
           linewidth = 0.3) +
  # Right next to the numbers and italic, so that they do not look like section titles.
  lab(x_n, y_sum, paste0("Sum of significant differences, ", names(y_sum)), hjust = 1,
      colour = "grey15", fontface = "italic") +
  lab(sums$x, sums$y, sums$wins, fontface = "bold") +
  # Column titles.
  lab(x_left, y_head, "Study", hjust = 0, colour = "grey35") +
  two_maps(x_two + 7.6, y_head) +
  lab(x_two + 18.5, y_head, "Juxtaposed", hjust = 0, colour = "grey35") +
  one_map(x_one + 3.5, y_head) +
  lab(x_one + 10.5, y_head, "Superimposed", hjust = 0, colour = "grey35") +
  lab(x_task, y_head, "Task", hjust = 0, colour = "grey35") +
  lab(x_n, y_head, "N", hjust = 1, colour = "grey35") +
  # The heads read as one sentence: question, task, and the three possible answers.
  lab(mean(x_panel) + panel_w / 2, y_head - 21.5, "Which was better when the task needed \u2026",
      colour = "grey35") +
  lab(x_panel + panel_w / 2, y_head - 11, unname(tasks), colour = "grey15",
      fontface = "bold") +
  # Six of the nine precedent tasks need both variables, so "Value only" does not fit here.
  lab(x_panel[["value"]] + panel_w / 2, heads$y[2], "All tasks", colour = "grey15",
      fontface = "bold") +
  lapply(x_panel + 0.5 * slot_w, two_maps, y = y_head) +
  lab(x_panel + 1.5 * slot_w, y_head, "n.d.", colour = "grey35") +
  lapply(x_panel + 2.5 * slot_w, one_map, y = y_head) +
  # Key, one line below the table: the three answers, then the two kinds of dots.
  # The line above it is darker and thicker than the others: here the table ends.
  annotate("segment", x = 0, xend = full, y = y_key - line / 2 - 4, colour = "grey25",
           linewidth = 0.6) +
  two_maps(key$x[1] + key$mark[1] / 2, y_key) +
  lab(key$x[2], y_key, "n.d.", hjust = 0, colour = "grey35") +
  one_map(key$x[3] + key$mark[3] / 2, y_key) +
  point(key$x[4] + key$mark[4] / 2, y_key) +
  point(key$x[5] + key$mark[5] / 2, y_key, open = TRUE) +
  lab(key$x + key$mark + key_pad, y_key, key$label, hjust = 0, colour = "grey15") +
  scale_x_continuous(limits = c(0, full), expand = c(0, 0)) +
  scale_y_reverse(limits = c(bottom, 0), expand = c(0, 0)) +
  coord_cartesian(clip = "off") +
  theme_void(base_family = "Lato") + theme(plot.margin = margin(0, 0, 0, 0))
ggsave_print(project_path("figures", "print", "literature_layout_figure.pdf"), fig,
             width = print_width[["full"]], height = bottom / 72)
print(sums[order(sums$part, sums$task_group, sums$slot), c("part", "task_group", "slot", "wins")],
      row.names = FALSE)
cat("results:", nrow(res), " rows:", nrow(rows), " marks:", nrow(marks), " height:", bottom,
    "pt\n")
