#' Estimate Morbidity Loss
#'
#' Calculates the economic loss associated with morbidity in animals.
#'
#' @param affected Number of affected animals.
#' @param duration Average duration of illness (days).
#' @param daily_loss Average production loss per animal per day.
#' @param treatment_cost Total treatment cost.
#'
#' @return An object of class \code{epi_loss}.
#'
#' @examples
#' morbidity_loss(
#'   affected = 20,
#'   duration = 14,
#'   daily_loss = 250,
#'   treatment_cost = 5000
#' )
#'
#' @export

morbidity_loss <- function(
    affected,
    duration,
    daily_loss,
    treatment_cost = 0
) {
  
  if (!is.numeric(affected) ||
      length(affected) != 1 ||
      affected < 0) {
    stop("'affected' must be a non-negative number.", call. = FALSE)
  }
  
  if (!is.numeric(duration) ||
      length(duration) != 1 ||
      duration < 0) {
    stop("'duration' must be a non-negative number.", call. = FALSE)
  }
  
  if (!is.numeric(daily_loss) ||
      length(daily_loss) != 1 ||
      daily_loss < 0) {
    stop("'daily_loss' must be a non-negative number.", call. = FALSE)
  }
  
  if (!is.numeric(treatment_cost) ||
      length(treatment_cost) != 1 ||
      treatment_cost < 0) {
    stop("'treatment_cost' must be a non-negative number.", call. = FALSE)
  }
  
  production_loss <- affected * duration * daily_loss
  
  total_loss <- production_loss + treatment_cost
  
  inputs <- list(
    affected = affected,
    duration = duration,
    daily_loss = daily_loss,
    treatment_cost = treatment_cost
  )
  
  details <- list(
    production_loss = production_loss,
    treatment_cost = treatment_cost
  )
  
  new_epi_loss(
    measure = "Morbidity Loss",
    estimate = total_loss,
    unit = "Currency",
    inputs = inputs,
    details = details
  )
}