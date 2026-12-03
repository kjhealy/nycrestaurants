## nyc_restaurants_sf — One row per establishment, point geometry

source(here::here("data-raw", "_source.R"))

if (!exists("nyc_restaurant_inspections_df")) {
  source(here("data-raw", "nyc_restaurant_inspections_df.R"))
}

nyc_restaurants_sf <- nyc_restaurant_inspections_df |>
  distinct(
    camis,
    dba,
    boro,
    building,
    street,
    zipcode,
    phone,
    cuisine,
    community_board,
    council_district,
    census_tract,
    bin,
    bbl,
    nta,
    latitude,
    longitude
  ) |>
  st_as_sf(
    coords = c("longitude", "latitude"),
    crs = st_crs("EPSG:4326"),
    na.fail = FALSE
  ) |>
  st_transform(crs = st_crs("EPSG:2263"))

stopifnot(anyDuplicated(nyc_restaurants_sf$camis) == 0)

usethis::use_data(nyc_restaurants_sf, overwrite = TRUE, compress = "xz")
