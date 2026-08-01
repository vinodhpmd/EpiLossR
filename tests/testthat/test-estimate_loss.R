library(testthat)

test_that("estimate_loss dispatches mortality", {
  
  x <- estimate_loss(
    type = "mortality",
    animals = 100,
    mortality = 5,
    value = 10000
  )
  
  expect_s3_class(x, "epi_loss")
  
  expect_equal(x$estimate, 50000)
  
})

test_that("estimate_loss dispatches morbidity", {
  
  x <- estimate_loss(
    type = "morbidity",
    affected = 20,
    duration = 10,
    daily_loss = 100,
    treatment_cost = 5000
  )
  
  expect_s3_class(x, "epi_loss")
  
  expect_equal(x$estimate, 25000)
  
})

test_that("invalid type throws an error", {
  
  expect_error(
    
    estimate_loss(type = "milk")
    
  )
  
})
test_that("estimate_loss returns identical object", {
  
  a <- estimate_loss(
    type = "mortality",
    animals = 100,
    mortality = 5,
    value = 10000
  )
  
  b <- mortality_loss(
    animals = 100,
    mortality = 5,
    value = 10000
  )
  
  expect_equal(a$estimate, b$estimate)
  
})