#' @title Calculate the mode
#'
#' @param x A numeric or categorical vector.
#' @param na.rm Logical. Should missing values be removed?
#' @return The most frequent value or values.
#' @export
ff_mode <- function(x, na.rm = TRUE) {
  if (na.rm) {
    x <- x[!is.na(x)]
  }

  if (length(x) == 0) {
    return(x)
  }

  values <- unique(x)

  frequencies <- vapply(
    values,
    function(value) sum(x == value),
    integer(1)
  )

  values[frequencies == max(frequencies)]
}
