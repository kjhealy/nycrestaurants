#' NYC restaurants
#'
#' Restaurants and college cafeterias in an active status in the DOHMH
#' restaurant inspection data, one row per establishment, with point
#' locations. EPSG:2263, NAD83 / New York Long Island (ftUS).
#'
#' @format ## `nyc_restaurants_sf`
#' A simple feature collection with 31,488 rows and 15 columns:
#' \describe{
#'   \item{camis}{Unique identifier for the establishment. Joins to
#'     [nyc_inspections_df] and [nyc_violations_df].}
#'   \item{dba}{Establishment name ("Doing Business As").}
#'   \item{boro}{Borough of the establishment. `NA` where the source records
#'     borough as "0".}
#'   \item{building}{Building number of the establishment.}
#'   \item{street}{Street name of the establishment.}
#'   \item{zipcode}{Zip code of the establishment.}
#'   \item{phone}{Phone number provided by the owner or manager.}
#'   \item{cuisine}{Cuisine of the establishment, as provided by the owner
#'     or manager.}
#'   \item{community_board}{Community board (three-digit code; first digit
#'     is the borough).}
#'   \item{council_district}{City Council district.}
#'   \item{census_tract}{Census tract (six-digit code, within borough).}
#'   \item{bin}{Building Identification Number.}
#'   \item{bbl}{Borough-Block-Lot identifier (10 digits).}
#'   \item{nta}{Neighborhood Tabulation Area code.}
#'   \item{geometry}{Point geometry in EPSG:2263. Empty for 813
#'     establishments with missing coordinates.}
#' }
#' @details
#' Includes establishments that have applied for a permit but have not yet
#' been inspected. See [nyc_restaurant_inspections_df] for details on
#' coverage and caveats.
#'
#' @author Kieran Healy
#' @source NYC Department of Health and Mental Hygiene, via NYC OpenData:
#'   <https://data.cityofnewyork.us/Health/DOHMH-New-York-City-Restaurant-Inspection-Results/43nn-pn8j>
"nyc_restaurants_sf"
