# Supplement figures fig:lit-tasks and fig:lit-visualizations (15 Dec 2026); they replace
# the single figure of literature_studies_figure.R.
#   Rscript scripts/literature_split_figures.R
# 1. figures/print/literature_tasks_figure.pdf (one column, 246 pt): task types and N.
# 2. figures/print/literature_visualizations_figure.pdf (full width, 504 pt): every
#    visualization compared, one row each; winners red.
# Rows/columns S1, S2... = groups of participants; see literature_studies_figure.R.
#
# Data: data/literature_studies.csv (tasks, N), data/literature_visualizations.csv.
# - best = 1: best, or tied for best, in at least one task of the study, from the column
#   "Best-performing visualization" of the former Table S3 (archived in llm-wiki/
#   claim-audits/tables-s2-s3-archive.md). Accuracy, score or rating; not response
#   time. "No clear winner" = no red dot. A row pools variants (HOP speeds, 20 and 50
#   dots, histogram types, text formats) and is red if one variant won.
# - MacEachren: Series 1 only (as in the former Table S2).
# - Sterzik: color = lightness; noise (3D Perlin noise) and waves distort the surface.
# - Greis: shaded bars = gradient; "expected values" = no uncertainty shown (their Table 1).
# - Gschwandtner: accumulated probability is pooled with the CDFs.
source("scripts/analysis_setup.R")

# Numbers of the footnotes in the figures' captions (supplement.typ, which checks them):
# 2 Wainer, 3 Kale (first figure), 4 MacEachren, 6 adjacent maps (second figure).
notes <- c("Wainer & Francolini" = "\u00b2", "Kale et al." = "\u00b3")
studies <- read.csv(project_path("data", "literature_studies.csv"), encoding = "UTF-8")
vis <- read.csv(project_path("data", "literature_visualizations.csv"))
studies$id <- paste(studies$paper, studies$study)
vis$id <- paste(vis$paper, vis$study)
studies$first <- !duplicated(studies$paper)
stopifnot(setequal(vis$id, studies$id), !anyDuplicated(vis[c("id", "visualization")]))
n <- nrow(studies)
txt <- print_text$small / .pt
txt_head <- print_text$text / .pt
shade <- "grey93"

base <- theme_minimal(base_size = print_text$text, base_family = "Lato") +
  theme(panel.grid = element_blank(), axis.title = element_blank(),
        axis.text.y = element_blank(), plot.margin = margin(0, 2, 0, 2),
        axis.text.x.top = element_text(size = print_text$small, angle = 45,
                                       hjust = 0, vjust = 0, colour = "grey20"))

## 1. Tasks and N ------------------------------------------------------------
tasks <- c(PT = "Perceptual task", SR = "Rating", QF = "Qualitative feedback",
           PJ = "Probability judgment", DM = "Decision-making")
our_tasks <- c("PT", "SR", "QF")
studies$row <- seq_len(n)
task <- do.call(rbind, lapply(seq_len(n), function(i) {
  data.frame(row = i, key = strsplit(studies$tasks[i], ";")[[1]])
}))
stopifnot(all(task$key %in% names(tasks)))
task$x <- match(task$key, names(tasks))
rule <- geom_hline(yintercept = which(studies$first)[-1] - 0.5, colour = "grey80",
                   linewidth = 0.3)
y_scale <- scale_y_reverse(limits = c(n + 0.5, 0.5), expand = c(0, 0))

labels <- ggplot(studies) + rule +
  geom_text(data = studies[studies$first, ],
            aes(x = 0, y = row, label = paste0(paper, " (", year, ")",
                                              ifelse(paper %in% names(notes), notes[paper], ""))),
            hjust = 0, size = txt, family = "Lato") +
  geom_text(aes(x = 1, y = row, label = study), hjust = 1, size = txt, family = "Lato",
            colour = "grey35") +
  scale_x_continuous(limits = c(0, 1), expand = c(0, 0), position = "top") +
  y_scale + base + theme(axis.text.x.top = element_blank())
task_panel <- ggplot(task, aes(x, row)) +
  annotate("rect", xmin = 0.5, xmax = length(our_tasks) + 0.5, ymin = 0.5,
           ymax = n + 0.5, fill = shade) +
  rule + geom_point(size = 1.6, colour = "grey15") +
  scale_x_continuous(limits = c(0.5, length(tasks) + 0.5), breaks = seq_along(tasks),
                     labels = tasks, position = "top", expand = c(0, 0)) +
  y_scale + base
n_panel <- ggplot(studies, aes(y = row)) + rule +
  geom_segment(aes(x = 1, xend = n, yend = row), linewidth = 2.2, colour = "grey60") +
  geom_text(aes(x = n * 1.2, label = n_label), hjust = 0, size = txt, family = "Lato",
            colour = "grey20") +
  scale_x_log10(limits = c(1, 9000), breaks = c(10, 1000),
                labels = c("10", "1,000"), position = "top", expand = c(0, 0)) +
  y_scale + base + labs(x = "N (log)") +
  theme(axis.title.x.top = element_text(size = print_text$small, hjust = 0.5),
        axis.ticks.x.top = element_line(colour = "grey60", linewidth = 0.3),
        axis.text.x.top = element_text(size = print_text$small, angle = 0, hjust = 0.5,
                                       vjust = 0),
        plot.margin = margin(0, 2, 0, 16))
fig_tasks <- labels + task_panel + free(n_panel, type = "label", side = "t") +
  plot_layout(widths = c(1.72, 0.95, 1))
ggsave_print(project_path("figures", "print", "literature_tasks_figure.pdf"), fig_tasks,
             width = print_width[["column"]], height = (n * 10.5 + 66) / 72)

## 2. Visualizations ---------------------------------------------------------
rows <- read.csv(encoding = "UTF-8", text = "group,key,label
Maps,juxtaposed,Adjacent maps
Maps,bivariate,Bivariate map
Maps,bivariate_continuous,Bivariate map (continuous colors)
Maps,vsup,Value-suppressing palette (VSUP)
Color,lightness,Lightness
Color,hue,Hue
Color,saturation,Saturation
Color,symbol_color,Symbol color
Color,surface_color,Surface color
Size and shape,symbol_size,Symbol size
Size and shape,symbol_shape,Symbol shape
Size and shape,tube_radius,Tube radius (sausages)
Size and shape,waves,Surface waves
Size and shape,noise,Surface noise
Placement,location,Location
Placement,arrangement,Arrangement
Placement,orientation,Orientation
Blur and texture,fuzziness,Fuzziness
Blur and texture,transparency,Transparency
Blur and texture,cloud,Cloud
Blur and texture,texture,Texture or grain
Outlines,hulls,Hulls
Outlines,contours,Contours
Samples,hops,HOPs (animated)
Samples,ensemble,Static ensemble
Intervals,error_bars,Error bars
Intervals,centered_error_bars,Centered error bars
Intervals,ambiguation,Ambiguation
Intervals,interval_plot,Interval plot
Intervals,ci_band,Line chart with CI band
Distributions,box_plot,Box plot
Distributions,violin,Violin plot
Distributions,gradient,Gradient plot or shaded bar
Distributions,histogram,Histogram
Distributions,pdf,Density (PDF)
Distributions,pdf_interval,Density with interval
Distributions,cdf,Cumulative probability (CDF)
Distributions,dotplot,Quantile dotplot
Text,text,Error or interval as text
Baseline,none,No uncertainty shown")
# Adjacent maps: our term (Adjacent plots). The 6 points to a footnote in the figure's
# caption (supplement.typ), not in the figure: "Also called juxtaposed maps (Correll et
# al.) or one-variable (univariate) map pairs (Wainer & Francolini)."
# Rows our designs use: adjacent and CI map, the two bivariate maps, uncertainty markers,
# HOP.
ours <- c("juxtaposed", "bivariate", "symbol_size", "hops")
stopifnot(setequal(rows$key, vis$visualization), all(ours %in% rows$key))
rows$y <- seq_len(nrow(rows))
rows$first <- !duplicated(rows$group)
m <- nrow(rows)
gap <- 0.35  # extra space between papers
studies$x <- seq_len(n) + gap * (cumsum(studies$first) - 1)
vis$x <- studies$x[match(vis$id, studies$id)]
vis$y <- rows$y[match(vis$visualization, rows$key)]
x_max <- max(studies$x) + 0.5
x_sep <- studies$x[studies$first][-1] - 0.5 - gap / 2
heads <- aggregate(x ~ paper + year, studies, mean)
# Last column: studies in which the row was best / studies that compared it.
rows$wins <- as.integer(tapply(vis$best, vis$visualization, sum)[rows$key])
rows$compared <- as.integer(table(vis$visualization)[rows$key])
x_sum <- x_max + 1.4
x_end <- x_max + 2.8
x_group <- -13.6
x_label <- -8.9
win <- "#C8102E"

fig_vis <- ggplot() +
  annotate("rect", xmin = x_label - 0.15, xmax = x_end, ymin = rows$y[rows$key %in% ours] - 0.5,
           ymax = rows$y[rows$key %in% ours] + 0.5, fill = shade) +
  annotate("segment", x = x_group, xend = x_end, y = rows$y[rows$first][-1] - 0.5,
           colour = "grey75", linewidth = 0.3) +
  annotate("segment", x = c(x_sep, x_max), y = 0.5, yend = m + 0.5, colour = "grey88",
           linewidth = 0.3) +
  geom_text(data = rows[rows$first, ], aes(x_group, y, label = group), hjust = 0,
            size = txt, family = "Lato", fontface = "bold") +
  geom_text(data = rows[rows$key != "juxtaposed", ], aes(x_label, y, label = label),
            hjust = 0, size = txt, family = "Lato", colour = "grey15") +
  # Plotmath: Lato has no superscript 4 or 6.
  annotate("text", x = x_label, y = rows$y[rows$key == "juxtaposed"], hjust = 0, size = txt,
           family = "Lato", colour = "grey15", parse = TRUE, label = "'Adjacent maps'^6") +
  geom_text(data = studies, aes(x, -0.1, label = study), size = txt, family = "Lato",
            colour = "grey35") +
  geom_text(data = heads, aes(x, -0.9, label = paste0("'", paper, " (", year, ")'",
                                                      ifelse(paper == "MacEachren et al.", "^4", ""))),
            parse = TRUE, hjust = 0, vjust = 0, angle = 45, size = txt, family = "Lato") +
  geom_point(data = vis[vis$best == 0, ], aes(x, y), size = 1.5, colour = "grey45") +
  geom_point(data = vis[vis$best == 1, ], aes(x, y), size = 2.3, colour = win) +
  geom_text(data = rows, aes(x_sum, y, label = paste0(wins, "/", compared),
                             colour = wins > 0), size = txt, family = "Lato") +
  scale_colour_manual(values = c(`TRUE` = "grey15", `FALSE` = "grey55"), guide = "none") +
  annotate("text", x = x_sum, y = 0.3, vjust = 0, lineheight = 0.9, label = "Wins/\nstudies", size = txt,
           family = "Lato", colour = "grey35") +
  # Key, top left.
  annotate("point", x = x_group + 0.3, y = c(-4.4, -3.1), size = c(2.3, 1.5),
           colour = c(win, "grey45")) +
  annotate("rect", xmin = x_group, xmax = x_group + 0.6, ymin = -2.2, ymax = -1.4,
           fill = "grey85") +
  annotate("text", x = x_group + 0.95, y = c(-4.4, -3.1, -1.8), hjust = 0, size = txt,
           family = "Lato", label = c("Best in at least one task (ties included)",
                                      "Also compared", "Used in our study")) +
  scale_x_continuous(limits = c(x_group, x_max + 3.2), expand = c(0, 0)) +
  scale_y_reverse(limits = c(m + 0.5, -7.2), expand = c(0, 0)) +
  coord_cartesian(clip = "off") +
  theme_void(base_family = "Lato") + theme(plot.margin = margin(0, 2, 2, 2))
ggsave_print(project_path("figures", "print", "literature_visualizations_figure.pdf"),
             fig_vis, width = print_width[["full"]], height = (m + 7.7) * 10 / 72)
