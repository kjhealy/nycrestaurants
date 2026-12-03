## nyc_inspections_df — One row per inspection

source(here::here("data-raw", "_source.R"))

if (!exists("nyc_restaurant_inspections_df")) {
  source(here("data-raw", "nyc_restaurant_inspections_df.R"))
}

nyc_inspections_df <- nyc_restaurant_inspections_df |>
  filter(!is.na(inspection_date)) |>
  distinct(
    camis,
    inspection_date,
    inspection_type,
    action,
    score,
    grade,
    grade_date,
    gradable
  ) |>
  separate_wider_delim(
    inspection_type,
    delim = " / ",
    names = c("inspection_program", "inspection_stage"),
    cols_remove = FALSE
  ) |>
  relocate(inspection_type, .after = inspection_date)

stopifnot(
  anyDuplicated(
    select(nyc_inspections_df, camis, inspection_date, inspection_type)
  ) ==
    0
)

usethis::use_data(nyc_inspections_df, overwrite = TRUE, compress = "xz")
