
# FantasyFootballStats

<!-- badges: start -->
<!-- badges: end -->

## Overview

This R package provides functions for analyzing fantasy football
player data for an entire league and between the individual franchises.

The package includes functions to calculate:

- Median Player Age
- Mode Player Positions
- Range Player Age

These functions can be used to summarize player information
and compare the 10 fantasy football franchises.

## Dataset

The package uses the `ff_data` dataset, which contains
information about my fantasy football league with player information.

The dataset includes:

291 observations and 7 variables.

## Installation

library(testthat)

library(devtools)

install_github("Ptunceren/FantasyFootballStats")

## Load package and dataset:

library(FantasyFootballStats)

data("ff_data")

## Vignette

For a more detailed tutorial, see the package vignette:

`FantasyFootballStats.Rmd`

The vignette demonstrates how to use the functions to explore the league statistics
as a whole and how to compare the 10 franchises separately. 

## AI Use Statement

I utilized ChatGPT for assistance on executing this package promptly and efficiently. All code was created, modified and reviewed by myself. 


## Author

Paul Tunceren
