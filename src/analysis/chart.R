icb_chart_ggplot <- ggplot(
  data = icb_ward_occ,
  aes(
    x = virtual_ward_capacity_per_100K_reg_gp,
    y = occupancy_rate_num,
    col = region
  )
) +
  geom_point() +
  scale_colour_manual(values = palette_tu, name = "NHS England Region") +
  scale_y_continuous(labels = percent, breaks = seq(0.4, 1, 0.1)) +
  labs(
    x = "Virtual Ward Capacity per 100,000 GP registered population",
    y = "Occupancy Rate (capped at 100%)",
    title = "There is significant variation in the available virtual ward capacity\nand occupancy rates across England",
    subtitle = "Monthly Virtual Ward Capacity Sitrep - October 2025",
    caption = "Source: NHS England - Monthly Virtual Ward SitRep"
  ) +
  theme(
    text = element_text(family = "Franklin Gothic Book"),
    strip.background = element_rect(fill = "#407EC9"),
    strip.text = element_text(colour = "#ffffff", size = 10),
    axis.text = element_text(size = 10),
    axis.title = element_text(size = 11),
    plot.title = element_text(size = 16, color = "#407EC9"),
    plot.subtitle = element_text(size = 11),
    panel.background = element_rect(fill = "#ffffff"),
    panel.grid.major = element_line(color = "#cecece", linewidth = 0.1),
    panel.grid.minor = element_blank(),
    axis.line = element_line(color = "#000000"),
    legend.position = "bottom",
    legend.text = element_text(size = 10)
  )


england_capacity   <- 19.7
england_occupancy  <- 0.798

x_min <- min(icb_ward_occ$virtual_ward_capacity_per_100K_reg_gp, na.rm = TRUE)
x_max <- max(icb_ward_occ$virtual_ward_capacity_per_100K_reg_gp, na.rm = TRUE)
y_min <- 0.4
y_max <- 1.05

x_mid_left  <- (x_min + england_capacity) / 2
x_mid_right <- (england_capacity + x_max) / 2
y_mid_low   <- (y_min + england_occupancy) / 2
y_mid_high  <- (england_occupancy + y_max) / 2

icb_chart_plotly <- plot_ly(
  data = icb_ward_occ,
  x = ~virtual_ward_capacity_per_100K_reg_gp,
  y = ~occupancy_rate_num,
  type = "scatter",
  mode = "markers",
  color = ~region,
  colors = palette_tu,
  hoverinfo = "text",
  text = ~ paste0(
    "<b>ICB:</b> ", icb_name, "<br>",
    "<b>Region:</b> ", region, "<br>",
    "<b>Capacity per 100,000 population (GP Registered):</b> ",
    round(virtual_ward_capacity_per_100K_reg_gp, 1), "<br>",
    "<b>Occupancy Rate:</b> ",
    scales::percent(occupancy_rate_num, accuracy = 0.1)
  ),
  marker = list(
    size = 12,
    opacity = 0.85
  )
) |>
  layout(
    title = list(
      text = paste0(
        "There is significant variation in the available virtual ward capacity<br>",
        "and occupancy rates across England",
        "<br><sup>Monthly Virtual Ward Capacity Sitrep - October 2025</sup>"
      ),
      font = list(
        family = "Franklin Gothic Book",
        size = 18,
        color = palette_tu[4]
      ),
      x = 0.05,
      xanchor = "left",
      y = 0.95
    ),
    xaxis = list(
      title = "Virtual Ward Capacity per 100,000 GP registered population",
      titlefont = list(size = 12, family = "Franklin Gothic Book"),
      tickfont = list(size = 11, family = "Franklin Gothic Book")
    ),
    yaxis = list(
      title = "Occupancy Rate (capped at 100%)",
      tickformat = ".0%",
      dtick = 0.1,
      range = c(y_min, y_max),
      titlefont = list(size = 12, family = "Franklin Gothic Book"),
      tickfont = list(size = 11, family = "Franklin Gothic Book")
    ),
    shapes = list(
      list(
        type = "line",
        xref = "x", yref = "y",
        x0 = england_capacity, x1 = england_capacity,
        y0 = y_min, y1 = y_max,
        line = list(
          dash = "dot",
          width = 1,
          color = "grey50"
        )
      ),
      list(
        type = "line",
        xref = "x", yref = "y",
        x0 = x_min, x1 = x_max,
        y0 = england_occupancy, y1 = england_occupancy,
        line = list(
          dash = "dot",
          width = 1,
          color = "grey50"
        )
      )
    ),
    annotations = list(
      list(
        text = "Source: NHS England - Monthly Virtual Ward SitRep",
        xref = "paper",
        yref = "paper",
        x = 0,
        y = -0.32,
        showarrow = FALSE,
        font = list(size = 10, family = "Franklin Gothic Book")
      ),
      list(
        x = x_mid_right + 3, y = y_mid_high,
        xref = "x", yref = "y",
        text = "<b>Higher occupancy<br>Higher capacity</b>",
        showarrow = FALSE,
        font = list(size = 12, family = "Franklin Gothic Book")
      ),
      list(
        x = x_mid_right, y = y_mid_low,
        xref = "x", yref = "y",
        text = "<b>Lower occupancy<br>Higher capacity</b>",
        showarrow = FALSE,
        font = list(size = 12, family = "Franklin Gothic Book")
      ),
      list(
        x = x_mid_left, y = y_mid_high,
        xref = "x", yref = "y",
        text = "<b>Higher occupancy<br>Lower capacity</b>",
        showarrow = FALSE,
        font = list(size = 12, family = "Franklin Gothic Book")
      ),
      list(
        x = x_mid_left - 3, y = y_mid_low,
        xref = "x", yref = "y",
        text = "<b>Lower occupancy<br>Lower capacity</b>",
        showarrow = FALSE,
        font = list(size = 12, family = "Franklin Gothic Book")
      )
    ),
    legend = list(
      title = list(text = "NHS England Region"),
      orientation = "h",
      x = 0.5,
      xanchor = "center",
      y = -0.35,
      font = list(size = 10, family = "Franklin Gothic Book")
    ),
    margin = list(t = 120, b = 80, l = 60, r = 40),
    paper_bgcolor = "white",
    plot_bgcolor = "white"
  )
