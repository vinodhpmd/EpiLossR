#' Convert epi_loss to data.frame
#'
#' @param x epi_loss object.
#' @param ... ignored.
#'
#' @return data.frame
#'
#' @export

as.data.frame.epi_loss <- function(x, ...) {
  
  data.frame(
    
    Measure = x$measure,
    
    Estimate = x$estimate,
    
    Unit = x$unit,
    
    stringsAsFactors = FALSE
    
  )
  
}