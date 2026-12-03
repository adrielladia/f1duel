#' 2025 Formula 1 race and qualifying results
#'
#'
#' @format A data frame with 479 rows and 10 columns:
#' \describe{
#'   \item{round}{Race number in the season (1 to 24).}
#'   \item{race}{Grand Prix name.}
#'   \item{date}{Race date.}
#'   \item{driver}{Three-letter driver code, e.g. "NOR".}
#'   \item{team}{Constructor (team) name.}
#'   \item{grid}{Starting grid position. NA means a pit lane start.}
#'   \item{finish}{Classified finishing position, including retirements.}
#'   \item{points}{Points scored in the race. Sprint races are not included.}
#'   \item{status}{Finished, Lapped, Retired, Disqualified, or Did not start.}
#'   \item{quali}{Qualifying position. NA if the driver has no qualifying result.}
#' }
#' @source Jolpica F1 API, \url{https://api.jolpi.ca/ergast/f1/}
"f1_2025"
