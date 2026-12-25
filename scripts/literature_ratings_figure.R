# Figure: how did people rate two maps (juxtaposed) and one map (superimposed)? Supplement
# figure fig:lit-ratings (17 Dec 2026). It holds opinions of the map; task performance is in
# literature_layout_figure.R (decision of 17 Dec).
#   Rscript scripts/literature_ratings_figure.R
# Output: figures/print/literature_ratings_figure.pdf (full width, 504 pt).
#
# Data: data/literature_ratings.csv, one line per dot (some are left out, see
# below); quotes and reasons for every line: llm-wiki/claim-audits/table-layout.md (same L numbers).
# - The place of a dot shows which layout was rated higher, not which one was better: a
#   rating has no correct answer. Left = two maps, middle = no difference, right = one map.
# - Filled and open dots as in literature_layout_figure.R: filled = significance test of
#   exactly this pair, open = no test of this pair.
# - Columns, rows and the two sections as in literature_layout_figure.R: uncertainty
#   studies, then precedents; within them by study (year), then by design.
# - Olson 1981, Experiment 4: medians without a test. A difference of at least two points
#   (scale 0 to 10) counts. Only the ratings that Leonowicz asked too, out of 21.
# - In the data but not in the figure (decisions of 17 Dec): MacEachren's ratings of the
#   data (number of clusters, reliability: never compared with a correct answer), Edwards & Nelson's confidence (their
#   score depends on whether the answer was right), and Olson's map with an explanatory note
#   (the two maps had none).
# - Not in the data: MacEachren's ratings of clustering and complexity of the whole map, and
#   Retchless' preference task (two maps were not among the choices).
# - Sums: filled dots left and right, one sum per section, as in literature_layout_figure.R.
source("scripts/analysis_setup.R")

res <- read.csv(project_path("data", "literature_ratings.csv"), encoding = "UTF-8")
res <- res[res$about == "map" & res$superimposed != "bivariate color with a note", ]
ratings <- c("easy to read" = "Easy to read",
             "pleasant" = "Pleasant",
             "shows each variable clearly" = "Shows each variable clearly",
             "shows how the variables relate" = "Shows relationship clearly",
             "interesting method" = "Interesting method",
             "unusual method" = "Unusual method",
             "would use this method" = "Would use this method",
             "better for the decision" = "Better for a planning decision",
             "preferred" = "Preferred (ranking of designs)")
two <- c("map pair" = "Two maps, one smaller", "two maps" = "Two maps", "two one-variable maps" = "Two maps",
         "separate map" = "Two maps")
# The row names of Figures S3 and S4; Table S3 explains them (25 Dec 2026).
one <- c("texture overlay" = "Hatching", "color merger" = "Bivariate map (discrete)",
         "contour overlay" = "Contour thickness",
         "grey dots on the map" = "Lightness of markers",
         "ring glyphs" = "Rings: mean ± SD",
         "bivariate color, no note" = "Bivariate map (discrete)",
         "bivariate color, 3×3" = "Bivariate map (discrete)")
stopifnot(setequal(res$rating, names(ratings)), res$juxtaposed %in% names(two),
          res$superimposed %in% names(one), !duplicated(res$id),
          res$evidence %in% c("test", "indirect", "descriptive"))
groups <- c(uncertainty = "1. Uncertainty studies: a value and its uncertainty",
            precedent = "2. Precedents: two variables, no uncertainty")
stopifnot(setequal(res$group, names(groups)))
res <- res[order(match(res$group, names(groups)), res$year, res$key,
                 match(res$superimposed, names(one)), match(res$rating, names(ratings))), ]
res$slot <- match(res$rated_higher, c("juxtaposed", "no_difference", "superimposed"))
stopifnot(!is.na(res$slot))
res$tested <- res$evidence == "test"
# The rule for Olson's medians.
olson <- res$key == "olson1981spectrally"
gap <- as.numeric(res$result_juxtaposed[olson]) - as.numeric(res$result_superimposed[olson])
stopifnot(res$slot[olson] == ifelse(gap >= 2, 1, ifelse(gap <= -2, 3, 2)))

## Layout in points ------------------------------------------------------------
full <- print_width[["full"]] * 72
line <- 10  # as in literature_layout_figure.R
slot_w <- 22
x_left <- 5
x_two <- 110
x_one <- 205
x_rating <- 295
x_panel <- full - 3 * slot_w
x_n <- x_panel - 6
top <- 42
res$row <- seq_len(nrow(res))
# Study, maps and N only where they change, as in Figure S3.
new_study <- !duplicated(res$key)
new_one <- !duplicated(res[c("key", "superimposed")])
# Every section has a title line and a sum row; spacing as in Figure S4.
first <- !duplicated(res$group)
sum_gap <- line + 5
res$y <- top + line * (res$row + cumsum(first) - 1) + (4 + sum_gap) * (cumsum(first) - 1) +
  2.5 * cumsum(new_study & !first)
heads <- data.frame(y = res$y[first] - line, label = unname(groups[res$group[first]]))
res$part <- ifelse(res$group == "precedent", "precedents", "uncertainty studies")
y_sum <- tapply(res$y, res$part, max) + sum_gap
sums <- expand.grid(slot = c(1, 3), part = names(y_sum), stringsAsFactors = FALSE)
sums$wins <- mapply(function(p, s) sum(res$tested & res$part == p & res$slot == s),
                    sums$part, sums$slot)
stopifnot(sum(sums$wins) == sum(res$tested & res$slot != 2))
y_key <- max(y_sum) + line + 10
bottom <- y_key + line / 2 + 1
res$x <- x_panel + (res$slot - 0.5) * slot_w

ink <- "grey35"
res$fill <- ifelse(res$tested, ink, "white")

## Drawing -----------------------------------------------------------------------
txt <- print_text$small / .pt
lab <- function(x, y, label, ...) {
  annotate("text", x = x, y = y, label = label, size = txt, family = "Lato", ...)
}
column <- function(x, label, hjust = 0, keep = TRUE) {
  keep <- rep_len(keep, nrow(res))
  lab(x, res$y[keep], label[keep], hjust = hjust, colour = "grey15")
}
point <- function(x, y, open = FALSE) {
  annotate("point", x = x, y = y, shape = 21, size = 1.75, stroke = 0.6, colour = ink,
           fill = if (open) "white" else ink)
}
# Symbols of the two layouts, as in literature_layout_figure.R.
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
text_w <- function(x) {
  systemfonts::string_width(x, family = "Lato", size = print_text$small)
}
key <- data.frame(label = c("Juxtaposed higher", "No difference", "Superimposed higher",
                            "With statistical test", "Without statistical test"))
key$mark <- c(2 * map_w + 1.2, text_w("n.d."), map_w, 5.5, 5.5)
key_pad <- 4
key$x <- cumsum(c(x_left, head(key$mark + key_pad + text_w(key$label) + 12, -1)))
# The two kinds of dots stand at the right edge.
dots <- 4:5
key$x[dots] <- key$x[dots] + full - 2 - (key$x[5] + key$mark[5] + key_pad + text_w(key$label[5]))
stopifnot(key$x[4] > key$x[3] + key$mark[3] + key_pad + text_w(key$label[3]) + 6)
y_head <- top - 15.5
panels <- expand.grid(slot = 1:3, row = res$row)
panels$x <- x_panel + (panels$slot - 1) * slot_w
panels$y <- res$y[panels$row]

fig <- ggplot() +
  geom_rect(data = panels, aes(xmin = x + 0.4, xmax = x + slot_w - 0.4,
                               ymin = y - line / 2 + 0.4, ymax = y + line / 2 - 0.4),
            fill = "grey94") +
  annotate("segment", x = 0, xend = full, y = heads$y - line / 2 - 1.5, colour = "grey75",
           linewidth = 0.3) +
  lab(x_left, heads$y, heads$label, hjust = 0, fontface = "bold") +
  column(x_left, paste0(res$paper, " (", res$year, ")"), keep = new_study) +
  column(x_two, unname(two[res$juxtaposed]), keep = new_study) +
  column(x_one, unname(one[res$superimposed]), keep = new_one) +
  column(x_rating, unname(ratings[res$rating])) +
  column(x_n, as.character(res$n), 1, keep = new_study) +
  geom_point(data = res, aes(x, y, fill = fill), shape = 21, size = 1.75, stroke = 0.6,
             colour = ink) +
  scale_fill_identity() +
  # Sums.
  annotate("segment", x = 0, xend = full, y = y_sum - line / 2 - 1.5, colour = "grey75",
           linewidth = 0.3) +
  lab(x_n, y_sum, paste0("Sum of significant differences, ", names(y_sum)), hjust = 1, colour = "grey15",
      fontface = "italic") +
  lab(x_panel + (sums$slot - 0.5) * slot_w, y_sum[sums$part], sums$wins, fontface = "bold") +
  # Column titles.
  lab(x_left, y_head, "Study", hjust = 0, colour = "grey35") +
  lab(x_rating, y_head, "Rating", hjust = 0, colour = "grey35") +
  two_maps(x_two + 7.6, y_head) +
  lab(x_two + 18.5, y_head, "Juxtaposed", hjust = 0, colour = "grey35") +
  one_map(x_one + 3.5, y_head) +
  lab(x_one + 10.5, y_head, "Superimposed", hjust = 0, colour = "grey35") +
  lab(x_n, y_head, "N", hjust = 1, colour = "grey35") +
  lab(x_panel + 1.5 * slot_w, y_head - 12, "Rated higher", colour = "grey15",
      fontface = "bold") +
  two_maps(x_panel + 0.5 * slot_w, y_head) +
  lab(x_panel + 1.5 * slot_w, y_head, "n.d.", colour = "grey35") +
  one_map(x_panel + 2.5 * slot_w, y_head) +
  # Key.
  annotate("segment", x = 0, xend = full, y = y_key - line / 2 - 4, colour = "grey25",
           linewidth = 0.6) +
  two_maps(key$x[1] + key$mark[1] / 2, y_key) +
  lab(key$x[2], y_key, "n.d.", hjust = 0, colour = "grey35") +
  one_map(key$x[3] + key$mark[3] / 2, y_key) +
  point(key$x[4] + key$mark[4] / 2, y_key) +
  point(key$x[5] + key$mark[5] / 2, y_key, open = TRUE) +
  lab(key$x + key$mark + key_pad, y_key, key$label, hjust = 0, colour = "grey15") +
  scale_x_continuous(limits = c(0, full), expand = c(0, 0)) +
  # The top 9 pt stay empty here, so they are cut off.
  scale_y_reverse(limits = c(bottom, 9), expand = c(0, 0)) +
  coord_cartesian(clip = "off") +
  theme_void(base_family = "Lato") + theme(plot.margin = margin(0, 0, 0, 0))
ggsave_print(project_path("figures", "print", "literature_ratings_figure.pdf"), fig,
             width = print_width[["full"]], height = (bottom - 9) / 72)
print(sums, row.names = FALSE)
cat("ratings:", nrow(res), " studies:", length(unique(res$key)), " height:", bottom - 9, "pt\n")
