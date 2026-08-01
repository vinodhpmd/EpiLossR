# Estimate Mortality Loss

Calculate the economic loss due to mortality in an animal population.

## Usage

``` r
mortality_loss(animals, mortality, value)
```

## Arguments

- animals:

  Total number of animals at risk.

- mortality:

  Number of animals that died.

- value:

  Monetary value per animal.

## Value

An object of class `epi_loss`.

## Examples

``` r
mortality_loss(
  animals = 100,
  mortality = 10,
  value = 50000
)
#> 
#> EpiLossR
#> -----------------------------
#> Measure : Mortality Loss 
#> Estimate: 5e+05 
#> Unit    : Currency 
```
