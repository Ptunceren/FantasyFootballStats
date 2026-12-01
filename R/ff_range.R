#' @title Calculate the range
#'
#' @param x A numeric vector.
#' @param na.rm Logical. Should missing values be removed?
#' @return The difference between the maximum and minimum values.
#' @export
ff_range <- function(x, na.rm = TRUE) {
  if (!is.numeric(x)) {
    stop("Input must be numeric.")
  }

  if (na.rm) {
    x <- x[!is.na(x)]
  }

  if (length(x) == 0) {
    return(NA_real_)
  }

  max(x) - min(x)
}
