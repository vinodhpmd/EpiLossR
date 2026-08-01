library(testthat)

test_that("zero mortality", {
  
  x <- mortality_loss(
    animals = 100,
    mortality = 0,
    value = 10000
  )
  
  expect_equal(x$estimate, 0)
  
})

test_that("all animals die", {
  
  x <- mortality_loss(
    animals = 100,
    mortality = 100,
    value = 10000
  )
  
  expect_equal(x$estimate, 1000000)
  
})

test_that("mortality greater than animals", {
  
  expect_error(
    
    mortality_loss(
      animals = 100,
      mortality = 101,
      value = 10000
    )
    
  )
  
})

test_that("negative animals", {
  
  expect_error(
    
    mortality_loss(
      animals = -1,
      mortality = 5,
      value = 10000
    )
    
  )
  
})

test_that("negative mortality", {
  
  expect_error(
    
    mortality_loss(
      animals = 100,
      mortality = -1,
      value = 10000
    )
    
  )
  
})

test_that("negative value", {
  
  expect_error(
    
    mortality_loss(
      animals = 100,
      mortality = 5,
      value = -1
    )
    
  )
  
})