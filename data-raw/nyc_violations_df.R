## nyc_violations_df — One row per violation citation

source(here::here("data-raw", "_source.R"))

if (!exists("nyc_restaurant_inspections_df")) {
  source(here("data-raw", "nyc_restaurant_inspections_df.R"))
}

nyc_violations_df <- nyc_restaurant_inspections_df |>
  filter(!is.na(inspection_date), !is.na(violation_code)) |>
  select(
    camis,
    inspection_date,
    inspection_type,
    violation_code,
    violation_description,
    critical_flag
  )

usethis::use_data(nyc_violations_df, overwrite = TRUE, compress = "xz")
