library(testthat)

test_that("mortality_loss returns correct values", {
  
  x <- mortality_loss(
    animals = 100,
    mortality = 5,
    value = 10000
  )
  
  expect_equal(
    x$estimate,
    50000
  )
  
  expect_equal(
    x$details$mortality_rate,
    0.05
  )
  
  expect_s3_class(
    x,
    "epi_loss"
  )
  
})

test_that("invalid mortality throws an error", {
  
  expect_error(
    mortality_loss(
      animals = 100,
      mortality = 120,
      value = 10000
    )
  )
  
})