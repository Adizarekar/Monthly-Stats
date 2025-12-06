library(testthat)
library(readr)

test_that("sample data loads", {
  df <- readr::read_csv("data_raw/sample_data.csv", show_col_types = FALSE)
  expect_true(nrow(df) >= 1)
})
