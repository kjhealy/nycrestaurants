## nyc_restaurant_inspections_df — Flat table of DOHMH inspection results

source(here::here("data-raw", "_source.R"))

rawpath <- here("data-raw", "restaurants")

gradable_types <- c(
  "Cycle Inspection / Initial Inspection",
  "Cycle Inspection / Re-inspection",
  "Pre-permit (Operational) / Initial Inspection",
  "Pre-permit (Operational) / Re-inspection"
)

gradable_actions <- c(
  "Violations were cited in the following area(s).",
  "No violations were recorded at the time of this inspection.",
  "Establishment Closed by DOHMH. Violations were cited in the following area(s) and those requiring immediate action were addressed."
)

nyc_restaurant_inspections_df <- read_csv(
  here(rawpath, "DOHMH_Restaurant_Inspection_Results_20261110.csv"),
  col_types = cols(.default = col_character())
) |>
  clean_names() |>
  rename(cuisine = cuisine_description) |>
  select(-location, -record_date) |>
  mutate(
    across(
      c(inspection_date, grade_date),
      \(x) mdy(x)
    ),
    inspection_date = if_else(
      year(inspection_date) == 1900,
      as.Date(NA),
      inspection_date
    ),
    boro = na_if(boro, "0"),
    score = as.integer(score),
    across(c(latitude, longitude), as.numeric),
    across(
      c(latitude, longitude),
      \(x) if_else(x == 0, NA_real_, x)
    ),
    community_board = as.integer(community_board),
    gradable = inspection_type %in%
      gradable_types &
      action %in% gradable_actions &
      inspection_date >= ymd("2010-07-27"),
    gradable = coalesce(gradable, FALSE)
  ) |>
  relocate(gradable, .after = inspection_type) |>
  arrange(camis, inspection_date, inspection_type, violation_code)

usethis::use_data(
  nyc_restaurant_inspections_df,
  overwrite = TRUE,
  compress = "xz"
)
