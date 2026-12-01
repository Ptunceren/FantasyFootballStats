# Loading the dataset
FF_data <- read.csv("FF_data.csv")

# Separate the data by franchise
team_data <- split(FF_data, FF_data$franchise_name)

# Calculate statistics for each franchise
team_summary <- do.call(
  rbind,
  lapply(names(team_data), function(team) {

    data <- team_data[[team]]

    data.frame(
      franchise = team,
      players = nrow(data),
      median_age = ff_median(data$age),
      mode_position = paste(ff_mode(data$pos), collapse = ", "),
      age_range = ff_range(data$age)
    )
  })
)

# franchise summary
team_summary
