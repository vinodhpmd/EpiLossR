library(testthat)

test_that("morbidity_loss calculates correctly", {
  
  x <- morbidity_loss(
    affected = 20,
    duration = 10,
    daily_loss = 100,
    treatment_cost = 5000
  )
  
  expect_equal(
    x$estimate,
    25000
  )
  
  expect_equal(
    x$details$production_loss,
    20000
  )
  
  expect_s3_class(
    x,
    "epi_loss"
  )
  
})

test_that("negative values generate errors", {
  
  expect_error(
    morbidity_loss(
      affected = -1,
      duration = 10,
      daily_loss = 100
    )
  )
  
})