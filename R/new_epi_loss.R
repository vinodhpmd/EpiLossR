#------------------------------------------------------------
# Internal constructor for epi_loss objects
#------------------------------------------------------------

new_epi_loss <- function(
    measure,
    estimate,
    unit,
    inputs,
    details = list()
) {
  
  stopifnot(is.character(measure))
  stopifnot(length(measure) == 1)
  
  stopifnot(is.numeric(estimate))
  stopifnot(length(estimate) == 1)
  
  stopifnot(is.character(unit))
  stopifnot(length(unit) == 1)
  
  stopifnot(is.list(inputs))
  stopifnot(is.list(details))
  
  structure(
    list(
      measure = measure,
      estimate = estimate,
      unit = unit,
      inputs = inputs,
      details = details
    ),
    class = "epi_loss"
  )
  
}