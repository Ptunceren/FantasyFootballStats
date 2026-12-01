#' @title Create a fantasy football franchise summary
#'
#' Creates a summary of player age and position for each franchise.
#'
#' @param data A data frame containing fantasy football player data.
#' @return An object of class `ff_franchise_summary`.
#' @export
ff_franchise_summary <- function(data) {

  required_columns <- c(
    "franchise_name",
    "age",
    "pos"
  )

  if (!all(required_columns %in% names(data))) {
    stop("Data must contain franchise_name, age, and pos.")
  }

  franchise_data <- split(
    data,
    data$franchise_name
  )

  summary_data <- do.call(
    rbind,
    lapply(names(franchise_data), function(franchise) {

      team_data <- franchise_data[[franchise]]

      data.frame(
        franchise = franchise,
        players = nrow(team_data),
        median_age = ff_median(team_data$age),
        mode_position = paste(
          ff_mode(team_data$pos),
          collapse = ", "
        ),
        age_range = ff_range(team_data$age)
      )
    })
  )

  rownames(summary_data) <- NULL

  class(summary_data) <- c(
    "ff_franchise_summary",
    "data.frame"
  )

  summary_data
}


#' Print a fantasy football franchise summary
#'
#' @param x An object of class `ff_franchise_summary`.
#' @param ... Additional arguments passed to print.
#' @export
print.ff_franchise_summary <- function(x, ...) {

  cat("Fantasy Football Franchise Summary\n")
  cat("---------------------------------\n")

  cat("Number of franchises:", nrow(x), "\n\n")

  print.data.frame(x, ...)

  invisible(x)
}
