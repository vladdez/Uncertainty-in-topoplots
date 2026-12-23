# Flow chart of a literature search in the style of PRISMA 2020, shared by
# literature_2d_flow_figure.R (Figure S1) and literature_layout_flow_figure.R.
# boxes: named list of character vectors, one line each; the first line is bold, and so is a
# line starting with "Not yet assessed: ". Left column: found, full, assessed, included; right
# of the arrows between them: title_out, sought_out, full_out. Full page width (504 pt) by
# default; width = "column" (246 pt) for a chart beside another figure, with shorter arrows.
# Boxes fit their text (22 Dec 2026): the left column is as wide as its longest line, each
# right box as wide as its own; the horizontal arrows have one length and the chart is centred.
# Returns the height in points.
draw_flow <- function(boxes, path, width = "full", arrow_len = 40) {
  full <- print_width[[width]] * 72
  line <- 9.5
  pad <- 5
  text_w <- function(x, bold = FALSE) {
    systemfonts::string_width(x, family = "Lato", size = print_text$small,
                              weight = if (bold) "bold" else "normal")  # pt: res = 72
  }
  # Bold lines: the first of each box and the second heading of sought_out.
  is_head <- function(b) seq_along(b) == 1 | startsWith(b, "Not yet assessed: ")
  box_w <- function(b) 2 * pad + 4 + max(mapply(text_w, b, is_head(b)))
  w_left <- max(sapply(boxes[c("found", "full", "assessed", "included")], box_w))
  w_side <- sapply(boxes[c("title_out", "sought_out", "full_out")], box_w)
  # PRISMA 2020 stage bands at the left (22 Dec 2026): Identification beside "found", Screening
  # from the first exclusion box to the last, Included beside "included". A box that stands
  # alone in its band is at least as tall as the band's label, turned 90 degrees.
  band_w <- 14
  band_gap <- 6
  stage <- c(found = "Identification", included = "Included")
  x_band <- (full - (band_w + band_gap + w_left + arrow_len + max(w_side))) / 2
  if (x_band < 0) stop("Flow chart ", round(full - 2 * x_band), " pt wide, more than the ",
                       round(full), " pt available: shorten the longest lines")
  x_left <- x_band + band_w + band_gap
  x_right <- x_left + w_left + arrow_len
  gap <- 14
  h <- sapply(boxes, function(b) length(b) * line + 2 * pad)
  for (k in names(stage)) h[k] <- max(h[k], text_w(stage[[k]], bold = TRUE) + 2 * pad)

  # Left column top to bottom; each right box is centred on the arrow that leads to it.
  left <- c("found", "full", "assessed", "included")
  right <- c(found = "title_out", full = "sought_out", assessed = "full_out")
  y <- 2
  top <- c()
  for (i in seq_along(left)) {
    k <- left[i]
    if (i > 1) {
      side <- right[[left[i - 1]]]
      y <- y + max(gap * 2, h[[side]] + gap)
    }
    top[k] <- y
    y <- y + h[[k]]
  }
  bottom <- y + 2
  box_df <- data.frame(key = left, x0 = x_left, x1 = x_left + w_left, y0 = top[left],
                       y1 = top[left] + h[left])
  arrow_y <- (box_df$y1[-nrow(box_df)] + box_df$y0[-1]) / 2
  side_df <- data.frame(key = unname(right), x0 = x_right, x1 = x_right + w_side[unname(right)],
                        y0 = arrow_y - h[unname(right)] / 2)
  side_df$y1 <- side_df$y0 + h[side_df$key]
  all_boxes <- rbind(box_df, side_df)
  rownames(all_boxes) <- all_boxes$key
  band_df <- data.frame(
    label = c("Identification", "Screening", "Included"),
    y0 = c(all_boxes["found", "y0"], all_boxes["title_out", "y0"], all_boxes["included", "y0"]),
    y1 = c(all_boxes["found", "y1"], all_boxes["full_out", "y1"], all_boxes["included", "y1"]))

  # Text starts at the top padding; in a box made taller for its band label it is centred.
  text_df <- do.call(rbind, lapply(seq_len(nrow(all_boxes)), function(i) {
    b <- boxes[[all_boxes$key[i]]]
    extra <- (all_boxes$y1[i] - all_boxes$y0[i] - (length(b) * line + 2 * pad)) / 2
    data.frame(x = all_boxes$x0[i] + pad,
               y = all_boxes$y0[i] + extra + pad + line * (seq_along(b) - 0.5),
               label = b, bold = is_head(b))
  }))

  ## Drawing -----------------------------------------------------------------------
  ink <- "grey35"
  txt <- print_text$small / .pt
  mid <- x_left + w_left / 2
  arrow_head <- arrow(length = unit(3.5, "pt"), type = "closed")
  fig <- ggplot() +
    geom_rect(data = band_df, aes(xmin = x_band, xmax = x_band + band_w, ymin = y0, ymax = y1),
              fill = "grey90", colour = NA) +
    annotate("text", x = x_band + band_w / 2, y = (band_df$y0 + band_df$y1) / 2,
             label = band_df$label, angle = 90, size = txt, family = "Lato",
             fontface = "bold", colour = "grey15") +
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
  ggsave_print(path, fig,
               width = print_width[[width]], height = bottom / 72)
  bottom
}
