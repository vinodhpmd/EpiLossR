#' Print epi_loss object
#'
#' @param x epi_loss object.
#' @param ... ignored.
#'
#' @export

print.epi_loss <- function(x, ...) {
  
  cat("\n")
  
  cat("EpiLossR\n")
  
  cat("-----------------------------\n")
  
  cat("Measure :", x$measure, "\n")
  
  cat("Estimate:", format(x$estimate,
                          big.mark = ","), "\n")
  
  cat("Unit    :", x$unit, "\n")
  
  invisible(x)
  
}