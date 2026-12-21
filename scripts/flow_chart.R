# Flow chart of a literature search in the style of PRISMA 2020, shared by
# literature_2d_flow_figure.R (Figure S1) and literature_layout_flow_figure.R.
# boxes: named list of character vectors, one line each; the first line is bold, and so is a
# line starting with "Not yet assessed: ". Left column: found, full, assessed, included; right
# of the arrows between them: title_out, sought_out, full_out. Full page width (504 pt).
# Returns the height in points.
draw_flow <- function(boxes, path) {
  full <- print_width[["full"]] * 72
  line <- 9.5
  pad <- 5
  w_left <- 200
  x_left <- 2
  # Right boxes as wide as their longest line (bold first lines measured bold), at the right edge.
  text_w <- function(x, bold = FALSE) {
    systemfonts::string_width(x, family = "Lato", size = print_text$small,
                              weight = if (bold) "bold" else "normal")  # pt: res = 72
  }
  # Bold lines: the first of each box and the second heading of sought_out.
  is_head <- function(b) seq_along(b) == 1 | startsWith(b, "Not yet assessed: ")
  w_right <- 2 * pad + 4 + max(unlist(lapply(boxes[c("title_out", "sought_out", "full_out")],
                                             function(b) mapply(text_w, b, is_head(b)))))
  x_right <- full - w_right - 2
  gap <- 14
  height <- function(b) length(b) * line + 2 * pad

  # Left column top to bottom; each right box is centred on the arrow that leads to it.
  left <- c("found", "full", "assessed", "included")
  right <- c(found = "title_out", full = "sought_out", assessed = "full_out")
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
               label = b, bold = is_head(b))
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
  ggsave_print(path, fig,
               width = print_width[["full"]], height = bottom / 72)
  bottom
}
