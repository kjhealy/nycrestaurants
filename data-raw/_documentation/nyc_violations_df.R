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
