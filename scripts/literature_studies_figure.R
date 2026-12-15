# Supplement figure (fig:lit-studies): the studies reviewed in Tables S2/S3 by
# technique family, task type and sample size. Run from the Analysis folder:
#   Rscript scripts/literature_studies_figure.R
# Writes figures/print/literature_studies_figure.pdf (full width, 504 pt).
#
# Unit of analysis (Kinkeldey et al. 2014): "Every sub-study that involved a
# different group of subjects was treated as a separate study." Tasks done by the
# same participants count as one study, whatever the paper calls them, so the
# S1, S2... rows here are not the E labels of Table S3. Data: data/literature_studies.csv
# (techniques and tasks separated by ";"). Decisions, checked against the papers'
# text in llm-wiki/raw (14 Dec 2026):
# - Wainer & Francolini: one study; E2 re-tested 8 of the same 16 people.
# - Sanyal, Hullman, Gschwandtner: one group each; their E labels are tasks.
# - MacEachren (72; 30) and Greis (survey 90; game 12): recruited separately,
#   counted as two studies although overlap is not stated.
# - Kale E2: between-subjects (E1 within), counted separately; N = 150 is from
#   the released data, not the paper (marked *).
# - Sterzik: three Prolific studies ("each participant only participated in one")
#   plus six expert interviews (S4); all nine metaphors in each.
source("scripts/analysis_setup.R")

studies <- read.csv(project_path("data", "literature_studies.csv"))
studies$row <- seq_len(nrow(studies))
studies$first <- !duplicated(studies$paper)
n_rows <- nrow(studies)

families <- c(
  juxtaposed = "Juxtaposed maps", bivariate = "Bivariate maps", size = "Size, shape",
  hops = "HOPs, ensembles", error_bars = "Error bars",
  interval_plots = "Interval plots, CI bands",
  distributions = "Distributions", color = "Color", blur = "Blur, texture",
  outlines = "Outlines", text = "Text"
)
# Families our designs use (grey columns), together at the left (you, 15 Dec 2026), in
# the order of Figure 1: adjacent and CI map = juxtaposed, the two bivariate maps,
# uncertainty markers = size, HOP. The CI map is three juxtaposed maps, not an error
# bar, so error bars and interval plots are not ours (you, 15 Dec 2026).
# Error bars (a range around a point) and interval plots or CI bands (the interval
# itself: Greis' line chart with CI, Gschwandtner's ambiguation, Fernandes' interval
# plot) are separate families (you, 15 Dec 2026); box plots count as distributions.
ours <- c("juxtaposed", "bivariate", "size", "hops")
stopifnot(identical(names(families)[seq_along(ours)], ours))
# Task types our study used (grey, at the left; you, 15 Dec 2026): perceptual tasks
# (Task 1 and Task 2), ratings, and qualitative feedback (open-ended comments).
tasks <- c(PT = "Perceptual task", SR = "Rating", QF = "Qualitative feedback",
           PJ = "Probability judgment", DM = "Decision")
our_tasks <- c("PT", "SR", "QF")
stopifnot(identical(names(tasks)[seq_along(our_tasks)], our_tasks))

long <- function(col, levels) {
  out <- do.call(rbind, lapply(seq_len(n_rows), function(i) {
    data.frame(row = i, key = strsplit(studies[[col]][i], ";")[[1]])
  }))
  stopifnot(all(out$key %in% names(levels)))
  out$key <- factor(out$key, levels = names(levels))
  out
}
tech <- long("techniques", families)
task <- long("tasks", tasks)

y_scale <- scale_y_reverse(limits = c(n_rows + 0.5, 0.5), expand = c(0, 0))
paper_breaks <- which(studies$first)[-1] - 0.5
rule <- geom_hline(yintercept = paper_breaks, colour = "grey80", linewidth = 0.3)
txt <- print_text$small / .pt
base <- theme_minimal(base_size = print_text$text, base_family = "Lato") +
  theme(panel.grid = element_blank(), axis.title = element_blank(),
        axis.text.y = element_blank(), plot.margin = margin(0, 2, 0, 2),
        axis.text.x.top = element_text(size = print_text$small, angle = 45,
                                       hjust = 0, vjust = 0, colour = "grey20"))

labels <- ggplot(studies) + rule +
  geom_text(data = studies[studies$first, ], aes(x = 0, y = row,
            label = paste0(paper, " (", year, ")")),
            hjust = 0, size = txt, family = "Lato") +
  geom_text(aes(x = 1, y = row, label = study), hjust = 1, size = txt,
            family = "Lato", colour = "grey35") +
  scale_x_continuous(limits = c(0, 1), expand = c(0, 0), position = "top") +
  y_scale + base + theme(axis.text.x.top = element_blank())

matrix_panel <- function(data, levels, highlight = character()) {
  hl <- data.frame(key = factor(highlight, levels = names(levels)))
  ggplot(data, aes(x = key, y = row)) +
    geom_tile(data = hl, aes(x = key, y = (n_rows + 1) / 2), height = n_rows,
              inherit.aes = FALSE, fill = "grey93") +
    rule +
    geom_point(size = 1.6, colour = "grey15") +
    scale_x_discrete(limits = names(levels), labels = levels, position = "top",
                     drop = FALSE) +
    y_scale + base
}
# Group headers above the slanted column names (you, 15 Dec 2026).
group_header <- theme(plot.title = element_text(size = print_text$text, face = "bold",
                                                hjust = 0, margin = margin(b = 2)),
                      plot.title.position = "panel")
tech_panel <- matrix_panel(tech, families, ours) + ggtitle("Technique family") +
  group_header
task_panel <- matrix_panel(task, tasks, our_tasks) + ggtitle("Task type") + group_header

n_panel <- ggplot(studies, aes(y = row)) + rule +
  geom_segment(aes(x = 1, xend = n, yend = row), linewidth = 2.2,
               colour = "grey60") +
  geom_text(aes(x = n * 1.15, label = n_label),
            hjust = 0, size = txt, family = "Lato", colour = "grey20") +
  scale_x_log10(limits = c(1, 6000), breaks = c(10, 100, 1000),
                labels = c("10", "100", "1,000"), position = "top",
                expand = c(0, 0)) +
  y_scale + base + labs(x = "N analyzed (log)") +
  theme(axis.title.x.top = element_text(size = print_text$small, hjust = 0.5),
        axis.ticks.x.top = element_line(colour = "grey60", linewidth = 0.3),
        axis.text.x.top = element_text(size = print_text$small, angle = 0,
                                       hjust = 0.5, vjust = 0))

# free(): the N axis title sits just above its tick labels instead of being aligned with
# the tall slanted column headers of the other panels (you, 15 Dec 2026).
fig <- labels + tech_panel + task_panel + free(n_panel, type = "label", side = "t") +
  plot_layout(widths = c(1.45, 11 * 0.21, 5 * 0.21, 1.05))

ggsave_print(
  project_path("figures", "print", "literature_studies_figure.pdf"), fig,
  width = print_width[["full"]], height = (n_rows * 10.5 + 74) / 72
)
