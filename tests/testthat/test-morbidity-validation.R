library(testthat)

test_that("zero affected", {
  
  x <- morbidity_loss(
    affected = 0,
    duration = 10,
    daily_loss = 100,
    treatment_cost = 0
  )
  
  expect_equal(x$estimate, 0)
  
})

test_that("zero duration", {
  
  x <- morbidity_loss(
    affected = 20,
    duration = 0,
    daily_loss = 100,
    treatment_cost = 0
  )
  
  expect_equal(x$estimate, 0)
  
})

test_that("zero treatment cost", {
  
  x <- morbidity_loss(
    affected = 20,
    duration = 10,
    daily_loss = 100,
    treatment_cost = 0
  )
  
  expect_equal(x$estimate, 20000)
  
})

test_that("negative affected", {
  
  expect_error(
    
    morbidity_loss(
      affected = -1,
      duration = 10,
      daily_loss = 100
    )
    
  )
  
})

test_that("negative duration", {
  
  expect_error(
    
    morbidity_loss(
      affected = 10,
      duration = -1,
      daily_loss = 100
    )
    
  )
  
})

test_that("negative daily loss", {
  
  expect_error(
    
    morbidity_loss(
      affected = 10,
      duration = 10,
      daily_loss = -1
    )
    
  )
  
})

test_that("negative treatment cost", {
  
  expect_error(
    
    morbidity_loss(
      affected = 10,
      duration = 10,
      daily_loss = 100,
      treatment_cost = -1
    )
    
  )
  
})