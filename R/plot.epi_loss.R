#' Plot epi_loss object
#'
#' @param x epi_loss object.
#' @param ... ignored.
#'
#' @return A bar plot.
#'
#' @export

plot.epi_loss <- function(x, ...) {
  
  graphics::barplot(
    
    height = x$estimate,
    
    names.arg = x$measure,
    
    col = "steelblue",
    
    main = x$measure,
    
    ylab = x$unit
    
  )
  
}