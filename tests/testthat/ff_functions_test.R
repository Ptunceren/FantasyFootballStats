library(testthat)
library(FantasyFootballStats)

test_that("ff_median calculates the median ages", {
  expect_equal(
    ff_median(c(10, 20, 30)),
    20
  )

  expect_equal(
    ff_median(c(10, 20, 30, 40)),
    25
  )

  expect_equal(
    ff_median(c(10, NA, 30)),
    20
  )
})


test_that("ff_mode identifies the most frequent positions", {
  expect_equal(
    ff_mode(c("WR", "RB", "WR")),
    "WR"
  )

  expect_equal(
    ff_mode(c(1, 2, 2, 3)),
    2
  )

  # Test tied modes
  expect_equal(
    sort(ff_mode(c("WR", "RB", "WR", "RB"))),
    c("RB", "WR")
  )
})


test_that("ff_range calculates the difference between max and min age", {
  expect_equal(
    ff_range(c(10, 20, 30)),
    20
  )

  expect_equal(
    ff_range(c(5, 5, 5)),
    0
  )

  expect_equal(
    ff_range(c(10, NA, 30)),
    20
  )
})
