library(testthat)

test_that("print.epi_loss works", {
  
  x <- mortality_loss(
    animals = 100,
    mortality = 5,
    value = 10000
  )
  
  expect_s3_class(x, "epi_loss")
  
  expect_invisible(print(x))
  
})

test_that("summary.epi_loss works", {
  
  x <- mortality_loss(
    animals = 100,
    mortality = 5,
    value = 10000
  )
  
  expect_invisible(summary(x))
  
})

test_that("plot.epi_loss works", {
  
  x <- mortality_loss(
    animals = 100,
    mortality = 5,
    value = 10000
  )
  
  expect_invisible(plot(x))
  
})

test_that("as.data.frame.epi_loss works", {
  
  x <- mortality_loss(
    animals = 100,
    mortality = 5,
    value = 10000
  )
  
  df <- as.data.frame(x)
  
  expect_s3_class(df, "data.frame")
  
  expect_equal(nrow(df), 1)
  
  expect_equal(df$Estimate, 50000)
  
})