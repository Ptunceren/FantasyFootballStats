#' @title Calculate the median
#'
#' @param x A numeric vector.
#' @param na.rm Logical. Should missing values be removed?
#' @return The median of the vector.
#' @export
ff_median <- function(x, na.rm = TRUE) {
  if (!is.numeric(x)) {
    stop("Input must be numeric.")
  }

  stats::median(x, na.rm = na.rm)
}
