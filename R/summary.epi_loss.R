#' Summarize an epi_loss object
#'
#' @param object An object of class \code{epi_loss}.
#' @param ... Additional arguments.
#'
#' @return Prints a summary.
#'
#' @export

summary.epi_loss <- function(object, ...) {
  
  cat("\n")
  cat("EpiLossR Summary\n")
  cat("==============================\n\n")
  
  cat("Measure :", object$measure, "\n")
  cat("Estimate:", format(object$estimate, big.mark = ","), "\n")
  cat("Unit    :", object$unit, "\n\n")
  
  cat("Inputs\n")
  cat("------\n")
  print(object$inputs)
  
  cat("\nDetails\n")
  cat("-------\n")
  print(object$details)
  
  invisible(object)
  
}