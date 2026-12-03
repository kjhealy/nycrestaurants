# NYC restaurants

Restaurants and college cafeterias in an active status in the DOHMH
restaurant inspection data, one row per establishment, with point
locations. EPSG:2263, NAD83 / New York Long Island (ftUS).

## Usage

``` r
nyc_restaurants_sf
```

## Format

### `nyc_restaurants_sf`

A simple feature collection with 31,488 rows and 15 columns:

- camis:

  Unique identifier for the establishment. Joins to
  [nyc_inspections_df](https://kjhealy.github.io/nycrestaurants/reference/nyc_inspections_df.md)
  and
  [nyc_violations_df](https://kjhealy.github.io/nycrestaurants/reference/nyc_violations_df.md).

- dba:

  Establishment name ("Doing Business As").

- boro:

  Borough of the establishment. `NA` where the source records borough as
  "0".

- building:

  Building number of the establishment.

- street:

  Street name of the establishment.

- zipcode:

  Zip code of the establishment.

- phone:

  Phone number provided by the owner or manager.

- cuisine:

  Cuisine of the establishment, as provided by the owner or manager.

- community_board:

  Community board (three-digit code; first digit is the borough).

- council_district:

  City Council district.

- census_tract:

  Census tract (six-digit code, within borough).

- bin:

  Building Identification Number.

- bbl:

  Borough-Block-Lot identifier (10 digits).

- nta:

  Neighborhood Tabulation Area code.

- geometry:

  Point geometry in EPSG:2263. Empty for 813 establishments with missing
  coordinates.

## Source

NYC Department of Health and Mental Hygiene, via NYC OpenData:
<https://data.cityofnewyork.us/Health/DOHMH-New-York-City-Restaurant-Inspection-Results/43nn-pn8j>

## Details

Includes establishments that have applied for a permit but have not yet
been inspected. See
[nyc_restaurant_inspections_df](https://kjhealy.github.io/nycrestaurants/reference/nyc_restaurant_inspections_df.md)
for details on coverage and caveats.

## Author

Kieran Healy
