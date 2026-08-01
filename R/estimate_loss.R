#' Estimate Economic Loss Due to Animal Diseases
#'
#' A unified interface for estimating direct economic losses due to
#' mortality or morbidity in animal diseases.
#'
#' @param type Type of loss estimation.
#' One of \code{"mortality"} or \code{"morbidity"}.
#' @param ... Arguments passed to the corresponding estimation function.
#'
#' @return
#' An object of class \code{epi_loss}.
#'
#' @examples
#' estimate_loss(
#'   type = "mortality",
#'   animals = 100,
#'   mortality = 5,
#'   value = 10000
#' )
#'
#' estimate_loss(
#'   type = "morbidity",
#'   affected = 20,
#'   duration = 10,
#'   daily_loss = 100,
#'   treatment_cost = 5000
#' )
#'
#' @export

estimate_loss <- function(type = c("mortality", "morbidity"), ...) {
  
  type <- match.arg(type)
  
  switch(
    type,
    
    mortality = mortality_loss(...),
    
    morbidity = morbidity_loss(...)
  )
  
}