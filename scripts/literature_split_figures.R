# 2D comparisons for the supplement. Run from the Analysis root:
#   Rscript scripts/literature_split_figures.R
# The older literature_studies.csv and literature_visualizations.csv archive
# the mixed-dimensional selection and its pooled "best" coding. Do not join
# those flags to this review: a display can lead on different outcomes.
source("scripts/analysis_setup.R")

read_review <- function(name) {
  read.csv(project_path("data", paste0("literature_2d_", name, ".csv")),
           encoding = "UTF-8", na.strings = character(), colClasses = "character")
}
screen <- read_review("screening")
results <- read_review("outcomes")
studies <- subset(screen, selection == "include")
# Chronological; ties keep the log's order (studies added later are appended to the log).
studies <- studies[order(as.integer(studies$year), seq_len(nrow(studies))), ]
# The downloaded Latin subset of Lato lacks the caron in Kubicek's name.
studies$author_font <- ifelse(grepl("\u010d", studies$paper, fixed = TRUE), "Arial", "Lato")
studies$n <- as.integer(studies$n)
studies$n_label <- as.character(studies$n)
studies$id <- paste(studies$key, studies$study)
results$id <- paste(results$key, results$study)
# "report": a further report of an included study (Silva 2020; 21 Dec 2026), not drawn.
# A study can fail several rules ("R3 and R5": Geshvadi, Zhang 2008; 22 Dec 2026).
stopifnot(all(screen$selection %in% c("include", "report") |
                vapply(strsplit(screen$selection, " and ", fixed = TRUE),
                       function(r) all(r %in% paste0("R", 1:6)), TRUE)),
          !anyDuplicated(screen[c("key", "study")]),
          all(nzchar(screen$reason)), all(nzchar(screen$source)),
          all(studies$n > 0), setequal(studies$id, results$id),
          !anyDuplicated(results[c("id", "type", "question")]),
          all(nzchar(results$source)), all(nzchar(results$question)))
studies$tasks <- vapply(studies$id, function(i)
  paste(unique(results$type[results$id == i]), collapse = ";"), "")
cat("Papers screened:", length(unique(screen$key)),
    " included:", length(unique(studies$key)), " groups:", nrow(studies), "\n")
studies$first <- !duplicated(studies$paper)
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
# S1 retains all categories, including tasks without a scored outcome.
# Open-ended feedback (key QF) requires collected and reported comments on an eligible
# display, written or spoken (thinking aloud). It never enters either result matrix. See the
# screening log. Expert interviews (EI): column `interviews` of the screening log. In an
# included study (Nadav-Greenberg S2) they add a dot; interviews outside the included studies
# (Ristovski S3, Schneider's formative ones as S2; both R2) get a row of their own under their
# publication, labeled with their study number, like our interviews (22 Dec 2026). These rows are not among the included studies:
# they count in the dot sums but not in the participant total. Labels as in journal.typ.
tasks <- c(PT = "Perceptual task", SR = "Subjective rating", QF = "Open-ended feedback",
           EI = "Expert interviews", PJ = "Probability judgment", DM = "Decision-making")
review_feedback <- nzchar(studies$qualitative_feedback)
studies$tasks[review_feedback] <- paste0(studies$tasks[review_feedback], ";QF")
review_interviews <- nzchar(studies$interviews)
studies$tasks[review_interviews] <- paste0(studies$tasks[review_interviews], ";EI")
studies_review <- studies  # restored for Figures S3 and S4 below
iv <- subset(screen, nzchar(interviews) & selection != "include")
stopifnot(all(iv$key %in% studies$key))
iv$author_font <- studies$author_font[match(iv$key, studies$key)]
iv$n <- as.integer(iv$n)
iv$n_label <- as.character(iv$n)
iv$id <- paste(iv$key, iv$study)
iv$tasks <- "EI"
iv$first <- FALSE
studies$first <- !duplicated(studies$paper)
studies <- rbind(studies, iv[names(studies)])
studies$included <- studies$selection == "include"
# Each interview row directly under its publication's studies.
studies <- studies[order(match(studies$key, studies$key), !studies$included), ]
n <- nrow(studies)
studies$row <- seq_len(n)
# Labels as in Figures S3 and S4 (you, 23 Dec 2026): first surname and year; the study
# number only for publications with more than one row.
studies$author_label <- paste(sub(" (et al[.]|& .*)$", "", studies$paper), studies$year)
studies$study_label <- ifelse(studies$key %in% studies$key[duplicated(studies$key)],
                              studies$study, "")
task <- do.call(rbind, lapply(seq_len(n), function(i) {
  data.frame(row = i, key = strsplit(studies$tasks[i], ";")[[1]])
}))
stopifnot(all(task$key %in% names(tasks)))
task$x <- match(task$key, names(tasks))
rule <- geom_hline(yintercept = which(studies$first)[-1] - 0.5, colour = "grey80",
                   linewidth = 0.3)
# Sum row below the last study, drawn as in literature_layout_figure.R: studies per task type
# and all participants (17 Dec).
stopifnot(!anyDuplicated(task[c("row", "key")]), !anyDuplicated(studies$id))
y_sum <- n + 1.35
sums <- data.frame(x = seq_along(tasks), label = tabulate(task$x, nbins = length(tasks)))
total <- format(sum(studies$n[studies$included]), big.mark = ",")
# Reference rows come after the subtotal. Never append them to the screen
# or to the literature outcomes used for the two subsequent figures.
numbers <- jsonlite::read_json(project_path("The Art of Uncertain Topoplots", "numbers.json"),
                               simplifyVector = TRUE)
experts <- read.csv(project_path("data", "interviews", "interview_participants.csv"),
                    encoding = "UTF-8")
stopifnot(!anyDuplicated(experts$Respondent),
          numbers$sample$n_participants == numbers$feedback$n_participants_total)
# Only some survey participants wrote open-ended feedback: they get their own row with their N
# (22 Dec 2026).
ours_n <- data.frame(row = n + c(3, 4, 5),
                     study = c("Interviews", "Open-ended feedback", "Survey"),
                     n = c(nrow(experts), numbers$feedback$n_participants_coded,
                           numbers$sample$n_participants))
ours_n$n_label <- as.character(ours_n$n)
our_task_rows <- data.frame(row = rep(ours_n$row, c(1, 1, 2)),
                            key = c("EI", "QF", "PT", "SR"))
our_task_rows$x <- match(our_task_rows$key, names(tasks))
our_tasks <- sort(unique(our_task_rows$x))
stopifnot(!anyNA(our_tasks), all(ours_n$n > 0), sum(sums$label) == nrow(task),
          ours_n$n[2] < ours_n$n[3])
sum_height <- 5.2
sum_line <- geom_hline(yintercept = n + c(0.65, 2.1), colour = "grey60", linewidth = 0.3)
y_scale <- scale_y_reverse(limits = c(n + 0.5 + sum_height, 0.5), expand = c(0, 0))

labels <- ggplot(studies) + rule + sum_line +
  annotate("text", x = 1, y = y_sum, label = "Earlier studies", hjust = 1, size = txt, family = "Lato",
           colour = "grey15", fontface = "italic") +
  annotate("text", x = 0, y = ours_n$row[1], label = "Our study", hjust = 0,
           size = txt, family = "Lato", fontface = "bold") +
  geom_text(data = ours_n, aes(x = 1, y = row, label = study), hjust = 1,
            size = txt, family = "Lato") +
  geom_text(data = studies[studies$first, ],
            aes(x = 0, y = row, label = author_label, family = I(author_font)),
            hjust = 0, size = txt) +
  geom_text(aes(x = 1, y = row, label = study_label), hjust = 1, size = txt, family = "Lato",
            colour = "grey35") +
  scale_x_continuous(limits = c(0, 1), expand = c(0, 0), position = "top") +
  y_scale + base + theme(axis.text.x.top = element_blank())
task_panel <- ggplot(task, aes(x, row)) +
  annotate("rect", xmin = our_tasks - 0.5, xmax = our_tasks + 0.5, ymin = 0.5,
           ymax = n + 0.5, fill = shade) +
  rule + sum_line + geom_point(size = 1.6, colour = "grey15") +
  geom_point(data = our_task_rows, size = 1.6, colour = "grey15") +
  geom_text(data = sums, aes(x, y_sum, label = label), size = txt, family = "Lato",
            fontface = "bold") +
  scale_x_continuous(limits = c(0.5, length(tasks) + 0.5), breaks = seq_along(tasks),
                     labels = tasks, position = "top", expand = c(0, 0)) +
  y_scale + base
n_panel <- ggplot(bind_rows(studies, ours_n), aes(y = row)) + rule + sum_line +
  annotate("text", x = 1, y = y_sum, label = total, hjust = 0, size = txt, family = "Lato",
           fontface = "bold") +
  geom_segment(aes(x = 1, xend = n, yend = row), linewidth = 2.2, colour = "grey60") +
  geom_text(aes(x = n * 1.2, label = n_label), hjust = 0, size = txt, family = "Lato",
            colour = "grey20") +
  scale_x_log10(limits = c(1, 12000), breaks = c(10, 1000),
                labels = c("10", "1,000"), position = "top", expand = c(0, 0)) +
  y_scale + base + labs(x = "N (log)") +
  theme(axis.title.x.top = element_text(size = print_text$small, hjust = 0.5),
        axis.ticks.x.top = element_line(colour = "grey60", linewidth = 0.3),
        axis.text.x.top = element_text(size = print_text$small, angle = 0, hjust = 0.5,
                                       vjust = 0),
        plot.margin = margin(0, 2, 0, 16))
fig_tasks <- labels + task_panel + free(n_panel, type = "label", side = "t") +
  plot_layout(widths = c(1.87, 1.08, 0.9)) +  # six task columns since 22 Dec (were 2.0, 0.95)
  plot_annotation(theme = theme(plot.margin = margin(0, 0, 0, 0)))
overview_height <- (n + sum_height) * 10 + 54
ggsave_print(project_path("figures", "print", "literature_tasks_figure.pdf"), fig_tasks,
             width = print_width[["column"]], height = overview_height / 72)
print(sums)
cat("participants:", total, " height:", overview_height, "pt\n")

studies <- studies_review
n <- nrow(studies)

## 2. Scored performance and display ratings -----------------------------------
# One observation per encoding and question. A response about a forecast is
# not a rating of the display. PJ remains in the task overview even when the
# reported statistic was an unscored choice frequency.
# "significant" lists the leaders that did significantly better than at least one
# other display on that question, by the authors' own tests; "test" gives the evidence.
marks <- do.call(rbind, lapply(seq_len(nrow(results)), function(i) {
  r <- results[i, ]
  compared <- strsplit(r$compared, ";")[[1]]
  leaders <- strsplit(r$leaders, ";")[[1]]
  significant <- strsplit(r$significant, ";")[[1]]
  stopifnot(length(compared) >= 2, !anyDuplicated(compared), all(leaders %in% compared),
            all(significant %in% leaders), nzchar(r$test))
  data.frame(id = r$id, type = r$type, question = r$question,
             key = compared, lead = compared %in% leaders,
             sig = compared %in% significant)
}))

encodings <- read.csv(text = "group,key,label
Maps,juxtaposed,Adjacent maps
Maps,bivariate,Bivariate map (discrete)
Maps,bivariate_continuous,Bivariate map (continuous)
Maps,vsup,Value-suppressing palette (VSUP)
Color,lightness,Lightness
Color,saturation,Saturation
Color,symbol_color,Marker color
Color,surface_color,Surface color
Color,fill,Circle fill
Color,outline,Circle outline
Size,symbol_size,Symbol size
Size,tessellation,Hexagonal cell size
Symbols,symbol_shape,Shape angularity
Blur and texture,fuzziness,Fuzziness
Blur and texture,transparency,Transparency
Blur and texture,texture,Texture or pattern
Blur and texture,contours,Contours
Blur and texture,chromatic,Chromatic aberration
Dynamic,toggle,Alternating maps
Dynamic,surface_animated,Animated surface
Dynamic,probability_map,Interactive probability map
Samples,hops,Hypothetical outcome plot (HOP)
Samples,linkedgrey,HOP + greyscale
Samples,hist,HOP + histogram
Samples,signature,HOP + spectral signatures
Samples,ensemble,Static ensemble
Samples,dot_map,Dot map
Intervals,upper,Upper-bound map
Intervals,bound_maps,Lower and upper bounds
Intervals,error_bars,Error bars
Intervals,glyph,Bullseye
Distributions,box_plot,Box plot
Distributions,dist_plot,Distribution plot
Text,legend,Legend statement
Text,text_label,Text label
Baseline,none,No uncertainty shown")
ours <- c("juxtaposed", "bound_maps", "bivariate", "symbol_size", "hops")
stopifnot(setequal(encodings$key, marks$key), !anyDuplicated(encodings$key))

draw_outcome <- function(ratings, filename) {
  d <- if (ratings) subset(marks, type == "SR") else subset(marks, type %in% c("PT", "DM", "PJ"))
  # One column per study for performance, one per question for ratings. The last
  # column of the figure counts the dots as drawn: filled red / all dots in the row.
  d$col <- if (ratings) paste(d$id, d$question) else d$id
  cells <- aggregate(cbind(lead, sig) ~ id + col + key, d, any)
  cells$lead <- as.logical(cells$lead)
  cells$sig <- as.logical(cells$sig)
  counted <- cells
  rows <- subset(encodings, key %in% d$key)
  rows$y <- seq_len(nrow(rows))
  rows$first <- !duplicated(rows$group)
  rows$total <- as.integer(table(counted$key)[rows$key])
  rows$wins <- as.integer(tapply(counted$sig, counted$key, sum)[rows$key])
  stopifnot(all(rows$wins <= rows$total), sum(rows$total) == nrow(counted))
  # Inside each group, most significant wins on top, then most studies (performance) or
  # questions (ratings); the list above breaks ties. Groups keep their order (22 Dec 2026).
  rows <- rows[order(match(rows$group, unique(rows$group)), -rows$wins, -rows$total, rows$y), ]
  rows$y <- seq_len(nrow(rows))
  rows$first <- !duplicated(rows$group)
  heads <- d[!duplicated(d$col), c("id", "col", "question")]
  heads <- heads[order(match(heads$id, studies$id)), ]
  info <- studies[match(heads$id, studies$id), ]
  # Both figures: first surname and year, the study only for papers with two studies
  # ("Nadav-Greenberg 2008 S1"); S3 as S4 since 23 Dec 2026 (you).
  heads$author_font <- info$author_font
  heads$sub <- heads$question
  # Keep compound surnames intact. In S4, wrap long names over their paired questions.
  surname <- sub(" (et al[.]|& .*)$", "", info$paper)
  wrap <- ratings & nchar(surname) > 11 &
    (duplicated(heads$id) | duplicated(heads$id, fromLast = TRUE))
  heads$label <- paste0(surname, ifelse(wrap, "\n", " "), info$year)
  multi <- info$key %in% studies$key[duplicated(studies$key)]
  heads$label[multi] <- paste(heads$label[multi], info$study[multi])
  # Horizontal coordinates in points, vertical coordinates in rows.
  left <- 199
  right <- 433
  step <- (right - left) / nrow(heads)
  heads$x <- left + (seq_len(nrow(heads)) - 0.5) * step
  cells$x <- heads$x[match(cells$col, heads$col)]
  cells$y <- rows$y[match(cells$key, rows$key)]
  m <- nrow(rows)
  edges <- left + (seq_len(nrow(heads)) - 1) * step
  shaded <- rows$y[rows$key %in% ours]
  red <- "#C8102E"
  summary_x <- 463
  # Legend from top to bottom; the last entry is the grey band.
  legend <- c(if (ratings) "Top rated, significantly better than another" else
                "Best, significantly better than another",
              if (ratings) "Top rated, but not significant or not tested" else
                "Best, but not significant or not tested",
              "Also compared", "Used in our study")
  legend_y <- -2.2 - 1.4 * rev(seq_along(legend) - 1)
  top <- if (ratings) 12 else 10
  # Center a single author heading over each study's rating questions.
  if (ratings) {
    first <- !duplicated(heads$id)
    authors <- heads[first, ]
    authors$left <- edges[first]
    authors$right <- c(authors$left[-1], right)
    authors$x <- (authors$left + authors$right) / 2
    # One short form for every column: adjectives, as Kardos's "Usable" (you, 23 Dec 2026).
    # Workload has no adjective that keeps its meaning, so it stays a noun.
    short <- c("Helpfulness" = "Helpful", "Readability" = "Readable",
               "Pleasantness" = "Pleasant", "Preference" = "Preferred",
               "Better for a planning decision" = "Preferred", "Usable" = "Usable",
               "Usability (SUS)" = "Usable", "Effectiveness" = "Effective",
               "Ease of use" = "Easy to use", "Clarity" = "Clear", "Would use" = "Would use",
               "Workload (NASA-TLX)" = "Workload")
    stopifnot(all(heads$sub %in% names(short)))
    heads$label <- unname(short[heads$sub])
  }
  fig <- ggplot() +
    annotate("rect", xmin = 65, xmax = 496, ymin = shaded - 0.5, ymax = shaded + 0.5,
             fill = shade) +
    annotate("segment", x = 1, xend = 496, y = rows$y[rows$first][-1] - 0.5,
             colour = "grey75", linewidth = 0.3) +
    annotate("segment", x = c(edges, right), y = 0.5, yend = m + 0.5,
             colour = "grey88", linewidth = 0.3) +
    geom_text(data = rows[rows$first, ], aes(1, y, label = group), hjust = 0, size = txt,
              family = "Lato", fontface = "bold") +
    geom_text(data = rows, aes(68, y, label = label), hjust = 0, size = txt,
              family = "Lato", colour = "grey15") +
    geom_text(data = heads, aes(x, -0.75, label = label, family = I(author_font)), angle = 65,
              size = txt, hjust = 0, vjust = 0.5, lineheight = 1) +
    geom_point(data = subset(cells, !lead), aes(x, y), size = 1.5, colour = "grey45") +
    geom_point(data = subset(cells, sig), aes(x, y), size = 2.3, colour = red) +
    geom_point(data = subset(cells, lead & !sig), aes(x, y), size = 1.9, shape = 21,
               stroke = 0.8, colour = red, fill = "white") +
    geom_text(data = rows, aes(summary_x, y, label = paste0(wins, "/", total)),
              size = txt, family = "Lato", colour = "grey20") +
    annotate("text", x = summary_x, y = 0.25, vjust = 0, size = txt, lineheight = 0.95,
             family = "Lato", label = if (ratings) "Winners /\nquestions" else "Winners /\nstudies", colour = "grey35") +
    annotate("point", x = 5, y = legend_y[c(1, 3)], size = c(2.3, 1.5),
             colour = c(red, "grey45")) +
    annotate("point", x = 5, y = legend_y[2], size = 1.9, shape = 21, stroke = 0.8,
             colour = red, fill = "white") +
    annotate("rect", xmin = 1.5, xmax = 8.5, ymin = -2.55, ymax = -1.85, fill = "grey85") +
    annotate("text", x = 15, y = legend_y, hjust = 0, size = txt,
             family = "Lato", label = legend) +
    scale_x_continuous(limits = c(0, 504), expand = c(0, 0)) +
    scale_y_reverse(limits = c(m + 0.5, -top), expand = c(0, 0)) +
    coord_cartesian(clip = "off") + theme_void(base_family = "Lato")
  # Performance only: the lightness row holds Leitner & Buttenfield, where lighter meant more certain
  # (best); the reverse direction was worst. Arrow after the label, explained in a caption footnote
  # (22 Dec 2026). Lato has no arrow glyph, so the arrow is set in Arial after the measured label.
  if (!ratings) {
    light <- rows[rows$key == "lightness", ]
    # Width of "Lightness" in Lato, in points (at 72 dpi, pixels = points), plus about one thin
    # space. Measured from the Lato file sysfonts downloaded; systemfonts alone falls back to Arial.
    ttf <- list.files(tempdir(), "[.]ttf$", full.names = TRUE)
    info <- systemfonts::font_info(path = ttf)
    lato <- ttf[info$family == "Lato" & !info$bold & !info$italic][1]
    gap <- systemfonts::string_width(light$label, path = lato, index = 0L,
                                     size = print_text$small, res = 72) + 1.5
    fig <- fig + annotate("text", x = 68 + gap, y = light$y, label = "\u2191", hjust = 0,
                          size = txt, family = "Arial", colour = "grey15")
  }
  if (ratings) {
    # Follow the slant of the question labels up to the shared study heading.
    # Each vertical row is 10 pt. The horizontal axis is already in points.
    rule_y <- -5.75
    shift <- (-0.75 - rule_y) * 10 / tan(65 * pi / 180)
    boundaries <- authors$left[-1]
    fig <- fig +
      annotate("segment", x = boundaries, xend = boundaries + shift,
               y = -0.75, yend = rule_y, colour = "grey84", linewidth = 0.25) +
      geom_segment(data = authors, aes(x = left + shift + 2, xend = right + shift - 2,
                                       y = rule_y, yend = rule_y),
                   colour = "grey55", linewidth = 0.25) +
      geom_text(data = authors, aes(x + shift, rule_y - 0.35, label = label,
                                    family = I(author_font)),
                angle = 65, size = txt, hjust = 0, vjust = 0.5)
  }
  cat(filename, "groups:", length(unique(d$id)), "columns:", nrow(heads),
      "rows:", m, "dots:", nrow(cells), "\n")
  ggsave_print(project_path("figures", "print", filename), fig,
               width = print_width[["full"]], height = (m + top + 0.5) * 10 / 72)
}
if (!"--tasks-only" %in% commandArgs(trailingOnly = TRUE)) {
  draw_outcome(FALSE, "literature_visualizations_figure.pdf")
  draw_outcome(TRUE, "literature_preferences_figure.pdf")
}
