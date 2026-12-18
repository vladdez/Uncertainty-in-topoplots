# Figure: flow chart of the 2D review (option B): records found, screened by title and
# abstract, full texts, included publications, with reasons for exclusion (18 Dec 2026).
#   Rscript scripts/literature_2d_flow_figure.R
# Output: figures/print/literature_2d_flow_figure.pdf (full width, 504 pt). Not in the
# supplement yet: it still shows the publications that wait for full-text screening.
#
# Data, all counts computed here so the chart follows the screening:
# - data/literature_2d_candidates.csv: one line per record found. first_pass "exclude" =
#   excluded from title and abstract; "already screened", "screened: ..." = full text read;
#   "full text" = full text still to screen; "open question" = waits for decision 13 (R3).
# - data/literature_2d_screening.csv: full-text decisions, one line per study; a publication
#   is included if one of its studies is. Five keys differ from the candidate list (e.g.
#   preston2022 vs preston2022communicating); the counts are checked against each other.
# - Rules R1-R6: Table S2 (supplement, tab:lit-criteria).

source("scripts/analysis_setup.R")

cand <- read.csv(project_path("data", "literature_2d_candidates.csv"), encoding = "UTF-8")
scr <- read.csv(project_path("data", "literature_2d_screening.csv"), encoding = "UTF-8")
stopifnot(!duplicated(cand$key),
          cand$first_pass %in% c("exclude", "already screened", "screened: include",
                                 "screened: exclude", "full text", "open question"))

## Counts ------------------------------------------------------------------------
# Sources: reference lists of the three reviews first, then papers citing Hullman et al.
# 2019, then everything else (web searches, earlier selection, one citation chain).
reviews <- grepl("(^|; )(Hullman 2019|Kinkeldey 2014|Tennant & Randall 2025)", cand$source)
citing <- !reviews & grepl("cites Hullman 2019", cand$source)
found <- c(reviews = sum(reviews), citing = sum(citing), other = sum(!reviews & !citing))

title_out <- cand[cand$first_pass == "exclude", ]
title_out$why <- ifelse(title_out$rule == "", "none", title_out$rule)
n_full <- sum(cand$first_pass != "exclude")
pending <- c(full_text = sum(cand$first_pass == "full text"),
             decision = sum(cand$first_pass == "open question"))

pub <- tapply(scr$selection, scr$key, function(s) {
  if (any(s == "include")) "include" else paste(sort(unique(s)), collapse = " and ")
})
n_assessed <- length(pub)
n_included <- sum(pub == "include")
n_studies <- sum(scr$selection == "include")
full_out <- table(pub[pub != "include"])
screened <- grepl("screened", cand$first_pass)
# Both files must agree on how many full texts were read; the candidate list marks the
# newer decisions itself ("screened: include" / "exclude"), which must not outnumber the log.
stopifnot(n_assessed == sum(screened),
          sum(cand$first_pass == "screened: include") <= n_included,
          sum(cand$first_pass == "screened: exclude") <= sum(pub != "include"),
          n_full == n_assessed + sum(pending),
          sum(found) == nrow(cand))

## Labels ------------------------------------------------------------------------
rule_text <- c(
  none = "No comparison of uncertainty encodings for 2D data",
  R1 = "R1: no peer-reviewed full text in English",
  R2 = "R2: no task performance or ratings",
  R3 = "R3: fewer than two encodings of value and uncertainty",
  R4 = "R4: comparing encodings not a main aim",
  R6 = "R6: no 2D data",
  "R2 and R6" = "R2 and R6",
  "R3 and R6" = "R3 and R6")
reasons <- function(counts) {
  counts <- counts[order(-counts, names(counts))]
  # The reason without a rule goes first, then rules by count.
  counts <- counts[order(names(counts) != "none")]
  stopifnot(names(counts) %in% names(rule_text))
  paste0(rule_text[names(counts)], ": ", counts)
}
fmt <- function(x) format(x, big.mark = ",")

boxes <- list(
  found = c(paste0("Records found: ", fmt(nrow(cand))),
            paste0("Reference lists of three reviews: ", found[["reviews"]]),
            paste0("Papers citing Hullman et al. 2019: ", found[["citing"]]),
            paste0("Other searches: ", found[["other"]])),
  full = paste0("Full texts sought: ", n_full),
  assessed = paste0("Full texts assessed: ", n_assessed),
  included = c(paste0("Included: ", n_included, " publications"),
               paste0("with ", n_studies, " studies")),
  title_out = c(paste0("Excluded by title and abstract: ", sum(nrow(title_out))),
                reasons(table(title_out$why))),
  pending = c(paste0("Not yet assessed: ", sum(pending)),
              paste0("Full text still to screen: ", pending[["full_text"]]),
              paste0("Waiting for a decision on R3: ", pending[["decision"]])),
  full_out = c(paste0("Excluded after reading the full text: ", sum(full_out)),
               reasons(full_out)))

## Layout in points ------------------------------------------------------------
full <- print_width[["full"]] * 72
line <- 9.5
pad <- 5
w_left <- 200
x_left <- 2
# Right boxes as wide as their longest line (bold first lines measured bold), at the right edge.
text_w <- function(x, bold = FALSE) {
  systemfonts::string_width(x, family = "Lato", size = print_text$small,
                            bold = bold)  # pt: res = 72
}
w_right <- 2 * pad + 4 + max(unlist(lapply(boxes[c("title_out", "pending", "full_out")],
                                           function(b) c(text_w(b[1], TRUE), text_w(b[-1])))))
x_right <- full - w_right - 2
gap <- 14
height <- function(b) length(b) * line + 2 * pad

# Left column top to bottom; each right box is centred on the arrow that leads to it.
left <- c("found", "full", "assessed", "included")
right <- c(found = "title_out", full = "pending", assessed = "full_out")
y <- 2
top <- c()
for (i in seq_along(left)) {
  k <- left[i]
  if (i > 1) {
    side <- right[[left[i - 1]]]
    y <- y + max(gap * 2, height(boxes[[side]]) + gap)
  }
  top[k] <- y
  y <- y + height(boxes[[k]])
}
bottom <- y + 2
box_df <- data.frame(key = left, x0 = x_left, x1 = x_left + w_left, y0 = top[left],
                     y1 = top[left] + sapply(boxes[left], height))
arrow_y <- (box_df$y1[-nrow(box_df)] + box_df$y0[-1]) / 2
side_df <- data.frame(key = unname(right), x0 = x_right, x1 = x_right + w_right,
                      y0 = arrow_y - sapply(boxes[right], height) / 2)
side_df$y1 <- side_df$y0 + sapply(boxes[side_df$key], height)
all_boxes <- rbind(box_df, side_df)

text_df <- do.call(rbind, lapply(seq_len(nrow(all_boxes)), function(i) {
  b <- boxes[[all_boxes$key[i]]]
  data.frame(x = all_boxes$x0[i] + pad, y = all_boxes$y0[i] + pad + line * (seq_along(b) - 0.5),
             label = b, bold = seq_along(b) == 1)
}))

## Drawing -----------------------------------------------------------------------
ink <- "grey35"
txt <- print_text$small / .pt
mid <- x_left + w_left / 2
arrow_head <- arrow(length = unit(3.5, "pt"), type = "closed")
fig <- ggplot() +
  geom_rect(data = all_boxes, aes(xmin = x0, xmax = x1, ymin = y0, ymax = y1),
            fill = "white", colour = ink, linewidth = 0.4) +
  annotate("segment", x = mid, xend = mid, y = box_df$y1[-nrow(box_df)], yend = box_df$y0[-1],
           colour = ink, linewidth = 0.4, arrow = arrow_head) +
  annotate("segment", x = mid, xend = x_right, y = arrow_y, yend = arrow_y,
           colour = ink, linewidth = 0.4, arrow = arrow_head) +
  annotate("text", x = text_df$x, y = text_df$y, label = text_df$label, hjust = 0,
           size = txt, family = "Lato", colour = "grey15",
           fontface = ifelse(text_df$bold, "bold", "plain")) +
  scale_x_continuous(limits = c(0, full), expand = c(0, 0)) +
  scale_y_reverse(limits = c(bottom, 0), expand = c(0, 0)) +
  coord_cartesian(clip = "off") +
  theme_void(base_family = "Lato") + theme(plot.margin = margin(0, 0, 0, 0))
ggsave_print(project_path("figures", "print", "literature_2d_flow_figure.pdf"), fig,
             width = print_width[["full"]], height = bottom / 72)
cat("found:", nrow(cand), " title/abstract out:", nrow(title_out), " full texts:", n_full,
    " assessed:", n_assessed, " pending:", sum(pending), " included:", n_included,
    "publications,", n_studies, "studies  height:", bottom, "pt\n")
