#' Fantasy Football Data
#'
#' A dataset containing Fantasy Football player and franchise data.
#'
#' @name ff_data
#' @docType data
#' @format A data frame with 291 rows and 7 variables:
#' \describe{
#'   \item{franchise_id}{Numeric identifier for the franchise.}
#'   \item{franchise_name}{Owner of the franchise.}
#'   \item{player_id}{Numeric identifier for the player.}
#'   \item{player_name}{Name of the player.}
#'   \item{pos}{Player position.}
#'   \item{team}{NFL team abbreviation.}
#'   \item{age}{Player age in years.}
#' }
#' @source I collected the data for this dataset.
#'
#' @examples
#' data(ff_data)
#' head(ff_data)
"ff_data"
