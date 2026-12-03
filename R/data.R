#' NYC restaurant inspections
#'
#' DOHMH restaurant inspections, one row per inspection. An inspection is
#' identified by `camis`, `inspection_date`, and `inspection_type`.
#'
#' @format ## `nyc_inspections_df`
#' A tibble with 92,918 rows and 10 columns:
#' \describe{
#'   \item{camis}{Unique identifier for the establishment. Joins to
#'     [nyc_restaurants_sf].}
#'   \item{inspection_date}{Date of inspection.}
#'   \item{inspection_type}{Combination of the inspection program and the
#'     type of inspection performed, e.g. "Cycle Inspection / Initial
#'     Inspection".}
#'   \item{inspection_program}{Inspection program, the first part of
#'     `inspection_type`: Cycle Inspection, Pre-permit (Operational),
#'     Pre-permit (Non-operational), Administrative Miscellaneous,
#'     Inter-Agency Task Force, Smoke-Free Air Act, Trans Fat, Calorie
#'     Posting, Sodium Warning, or Accelerated Inspection Program.}
#'   \item{inspection_stage}{Stage of the inspection, the second part of
#'     `inspection_type`: Initial Inspection, Re-inspection, Reopening
#'     Inspection, Compliance Inspection, or Second Compliance Inspection.}
#'   \item{action}{Action associated with the inspection. See
#'     [nyc_restaurant_inspections_df] for values.}
#'   \item{score}{Total score for the inspection. Lower is better. Updated
#'     based on adjudication results.}
#'   \item{grade}{Grade associated with the inspection: A, B, C; N = Not
#'     yet graded; Z = Grade pending; P = Grade pending issued on re-opening
#'     following an initial inspection that resulted in a closure.}
#'   \item{grade_date}{Date the grade was issued.}
#'   \item{gradable}{Logical. `TRUE` if the inspection is gradable according
#'     to DOHMH guidance. See [nyc_restaurant_inspections_df].}
#' }
#' @details
#' Establishments not yet inspected are excluded. Grades given on a
#' reopening inspection are derived from the previous re-inspection, so
#' score and grade are not consistent on reopening inspections. See
#' [nyc_restaurant_inspections_df] for details on coverage and caveats.
#'
#' @author Kieran Healy
#' @source NYC Department of Health and Mental Hygiene, via NYC OpenData:
#'   <https://data.cityofnewyork.us/Health/DOHMH-New-York-City-Restaurant-Inspection-Results/43nn-pn8j>
"nyc_inspections_df"

#' NYC restaurant inspection results (flat table)
#'
#' Cleaned version of the DOHMH New York City Restaurant Inspection Results
#' dataset, with one row per violation citation. Inspections with no
#' violations are represented by a single row with no violation code, and
#' establishments that have not yet been inspected by a single row with a
#' missing inspection date.
#'
#' @format ## `nyc_restaurant_inspections_df`
#' A tibble with 295,292 rows and 26 columns:
#' \describe{
#'   \item{camis}{Unique identifier for the establishment. Static per
#'     restaurant permit.}
#'   \item{dba}{Establishment name ("Doing Business As"). May change at the
#'     discretion of the owner.}
#'   \item{boro}{Borough of the establishment. Note that there may be
#'     discrepancies between zip code and borough due to differences between
#'     mailing address and physical location. `NA` where the source records
#'     borough as "0".}
#'   \item{building}{Building number of the establishment.}
#'   \item{street}{Street name of the establishment.}
#'   \item{zipcode}{Zip code of the establishment.}
#'   \item{phone}{Phone number provided by the owner or manager.}
#'   \item{cuisine}{Cuisine of the establishment. Optional field provided by
#'     the owner or manager.}
#'   \item{inspection_date}{Date of inspection. `NA` for establishments that
#'     have not yet been inspected (recorded as 1900-01-01 in the source).}
#'   \item{action}{Action associated with the inspection. One of "Violations
#'     were cited in the following area(s).", "No violations were recorded at
#'     the time of this inspection.", "Establishment Closed by DOHMH.
#'     Violations were cited in the following area(s) and those requiring
#'     immediate action were addressed.", "Establishment re-opened by
#'     DOHMH.", or "Establishment re-closed by DOHMH.".}
#'   \item{violation_code}{Violation code. See [nyc_violations_df].}
#'   \item{violation_description}{Violation description. Wording for a
#'     given code has changed over time.}
#'   \item{critical_flag}{"Critical", "Not Critical", or "Not Applicable".
#'     Critical violations are those most likely to contribute to foodborne
#'     illness.}
#'   \item{score}{Total score for the inspection. Lower is better. Scores
#'     are updated based on adjudication results.}
#'   \item{grade}{Grade associated with the inspection: A, B, C; N = Not
#'     yet graded; Z = Grade pending; P = Grade pending issued on re-opening
#'     following an initial inspection that resulted in a closure.}
#'   \item{grade_date}{Date the grade was issued.}
#'   \item{inspection_type}{Combination of the inspection program and the
#'     type of inspection performed, e.g. "Cycle Inspection / Initial
#'     Inspection".}
#'   \item{gradable}{Logical. `TRUE` if the inspection is a gradable
#'     inspection according to DOHMH guidance; see Details.}
#'   \item{latitude}{Latitude (WGS84). `NA` where missing or recorded as 0.}
#'   \item{longitude}{Longitude (WGS84). `NA` where missing or recorded as
#'     0.}
#'   \item{community_board}{Community board (three-digit code; first digit
#'     is the borough).}
#'   \item{council_district}{City Council district.}
#'   \item{census_tract}{Census tract (six-digit code, within borough).}
#'   \item{bin}{Building Identification Number.}
#'   \item{bbl}{Borough-Block-Lot identifier (10 digits).}
#'   \item{nta}{Neighborhood Tabulation Area code.}
#' }
#' @details
#' The dataset contains every sustained or not yet adjudicated violation
#' citation from every full or special program inspection conducted up to
#' three years prior to the most recent inspection, for restaurants and
#' college cafeterias in an active status on the record date (2026-11-09).
#' Establishments that go out of business are removed, and violations
#' dismissed on adjudication are removed. The data are therefore **not**
#' suitable for historical comparisons across years.
#'
#' Letter grading began on July 27, 2010. A score below 14 on an initial or
#' re-inspection results in an A. On re-inspection, 14--27 points results in
#' a B and 28 or more in a C. Letter grading was paused from March 17, 2020
#' to July 19, 2021 due to COVID-19. Special Program and Administrative
#' violations (codes 15--22) do not contribute to score or grade.
#'
#' An inspection is flagged `gradable` when its `inspection_type` is one of
#' Cycle Inspection or Pre-permit (Operational) Initial Inspection or
#' Re-inspection; its `action` reports violations cited, no violations, or
#' closure; and it took place on or after 2010-07-27. Scores and grades may
#' be inconsistent with each other because of data system limitations and
#' adjudication.
#'
#' @author Kieran Healy
#' @source NYC Department of Health and Mental Hygiene, via NYC OpenData:
#'   <https://data.cityofnewyork.us/Health/DOHMH-New-York-City-Restaurant-Inspection-Results/43nn-pn8j>
"nyc_restaurant_inspections_df"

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

#' NYC restaurant violation citations
#'
#' Violations cited during DOHMH restaurant inspections, one row per
#' citation.
#'
#' @format ## `nyc_violations_df`
#' A tibble with 288,197 rows and 6 columns:
#' \describe{
#'   \item{camis}{Unique identifier for the establishment.}
#'   \item{inspection_date}{Date of inspection.}
#'   \item{inspection_type}{Combination of the inspection program and the
#'     type of inspection performed. Together with `camis` and
#'     `inspection_date`, joins to [nyc_inspections_df].}
#'   \item{violation_code}{Violation code. Codes 15--22 are Special Program
#'     and Administrative violations that do not count toward score or
#'     grade.}
#'   \item{violation_description}{Violation description. The wording for a
#'     given code has changed over time, so there are more distinct
#'     descriptions than codes.}
#'   \item{critical_flag}{"Critical", "Not Critical", or "Not Applicable".
#'     Critical violations are those most likely to contribute to foodborne
#'     illness.}
#' }
#' @details
#' Violations dismissed on adjudication are removed from the source data.
#' For the full list of violations and their point values, see the DOHMH
#' "Blue Book": <https://www1.nyc.gov/assets/doh/downloads/pdf/rii/blue-book.pdf>.
#'
#' @author Kieran Healy
#' @source NYC Department of Health and Mental Hygiene, via NYC OpenData:
#'   <https://data.cityofnewyork.us/Health/DOHMH-New-York-City-Restaurant-Inspection-Results/43nn-pn8j>
"nyc_violations_df"
