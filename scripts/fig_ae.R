.line <- lst(
  color = "grey85",
  type = "solid"
)

.params <- lst(
  axis.label.size = 3.5,
  axis.label.offset = 1.075,
  axis.line.colour = .line$color,
  gridline.min.linetype = .line$type,
  gridline.min.colour = .line$color,
  gridline.mid.linetype = .line$type,
  gridline.mid.colour = .line$color,
  gridline.max.linetype = .line$type,
  gridline.max.colour = .line$color,
  grid.label.size = 4,
  gridline.label.offset = -0.01,
  centre.y = -0.4,
  group.line.width = 1,
  group.colours = c("#A936F1", "#199696", "#FF9719"),
  fill = TRUE,
  fill.alpha = 0.015,
  draw.points = FALSE,
  font.radar = "luciole",
  background.circle.transparency = 0,
  legend.text.size = 10,
  plot.extent.y.sf = 1.1
)

c("any_grade", "grade3") |>
  set_names() |>
  imap(
    ~ read_delim(glue("data/BIOMEDE_AE_{.}.csv")) |>
      pivot_longer(
        cols = -1,
        names_to = "trt",
        values_to = .
      ) |>
      mutate(
        "{.}" := .data[[.]] |> str_remove("%") |> as.numeric(),
        "{.}" := .data[[.]] / 100 |> round(1)
      ) |>
      pivot_wider(
        names_from = 1,
        values_from = all_of(.)
      ) |>
      ggradar(!!!.params) |>
      rlang::inject() +
      guides(color = guide_legend(position = "inside")) +
      theme(
        legend.key = element_blank(),
        legend.background = element_blank()
      )
  ) |>
  easy_out_map(
    filename = "fig_ae",
    size = c(9, 12)
  )
