#' Estimate Mortality Loss
#'
#' Calculate the economic loss due to mortality in an animal population.
#'
#' @param animals Total number of animals at risk.
#' @param mortality Number of animals that died.
#' @param value Monetary value per animal.
#'
#' @return An object of class \code{epi_loss}.
#'
#' @examples
#' mortality_loss(
#'   animals = 100,
#'   mortality = 10,
#'   value = 50000
#' )
#'
#' @export

mortality_loss <- function(animals,
                           mortality,
                           value) {
  
  if (!is.numeric(animals) || length(animals) != 1 || animals <= 0) {
    stop("'animals' must be a positive number.", call. = FALSE)
  }
  
  if (!is.numeric(mortality) || length(mortality) != 1 || mortality < 0) {
    stop("'mortality' must be a non-negative number.", call. = FALSE)
  }
  
  if (mortality > animals) {
    stop("'mortality' cannot exceed 'animals'.", call. = FALSE)
  }
  
  if (!is.numeric(value) || length(value) != 1 || value < 0) {
    stop("'value' must be a non-negative number.", call. = FALSE)
  }
  
  inputs <- list(
    animals = animals,
    mortality = mortality,
    value = value
  )
  
  details <- list(
    mortality_rate = mortality / animals,
    deaths = mortality
  )
  
  new_epi_loss(
    measure = "Mortality Loss",
    estimate = mortality * value,
    unit = "Currency",
    inputs = inputs,
    details = details
  )
  
}