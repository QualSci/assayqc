chart_title <- function(chart, title) {
  if (is.null(title) || !nzchar(title)) chart else paste0(chart, " - ", title)
}

# Caption summarising the flags in a control chart table.
cc_caption <- function(tbl) {
  limits <- sum(tbl$sigma.signal, na.rm = TRUE)
  shift <- sum(tbl$runs.signal, na.rm = TRUE)
  head <- "Data is out of control and should be investigated for cause (see chart data)."
  lim_msg <- "Run Data outside of control limits."
  shift_msg <- "A shift in the center line has occurred. Runs prior to detection are involved."
  if (limits + shift == 0) {
    "Pass, data is in control."
  } else if (limits > 0 && shift > 0) {
    paste(head, lim_msg, shift_msg, sep = "\n")
  } else if (limits > 0) {
    paste(head, lim_msg, sep = "\n")
  } else {
    paste(head, shift_msg, sep = "\n")
  }
}

# Control chart with a log10 y axis, from an internal cc_table() tibble.
cc_plot <- function(tbl) {
  long <- data.frame(
    Run = rep(tbl$Run, 4),
    Line = rep(c("Data", "CL", "LCL", "UCL"), each = nrow(tbl)),
    Data = c(tbl$Data, tbl$CL, tbl$LCL, tbl$UCL)
  )
  long$Lines <- ifelse(
    long$Line == "Data", "Data",
    ifelse(long$Line == "CL", "Center Line", "Control Limit")
  )
  ggplot2::ggplot(
    long,
    ggplot2::aes(x = .data$Run, y = .data$Data, group = .data$Line,
                 color = .data$Lines)
  ) +
    ggplot2::geom_line(na.rm = TRUE) +
    ggplot2::geom_point(data = long[long$Line == "Data", ],
                        show.legend = FALSE, na.rm = TRUE) +
    ggplot2::scale_colour_manual(values = c(
      "Data" = "black", "Center Line" = "mediumblue", "Control Limit" = "red"
    )) +
    ggplot2::scale_y_continuous(trans = "log10") +
    ggplot2::labs(caption = cc_caption(tbl)) +
    ggplot2::theme_linedraw() +
    ggplot2::theme(legend.position = "right")
}
