icb_ward_occ <- icb_ward_occ_raw |>
  mutate(
    occupancy_rate_num = case_when(
      occupancy_rate == "100%*" ~ 1,
      TRUE ~ as.numeric(occupancy_rate)
    )
  )
