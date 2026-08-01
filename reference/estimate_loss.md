# Estimate Economic Loss Due to Animal Diseases

A unified interface for estimating direct economic losses due to
mortality or morbidity in animal diseases.

## Usage

``` r
estimate_loss(type = c("mortality", "morbidity"), ...)
```

## Arguments

- type:

  Type of loss estimation. One of `"mortality"` or `"morbidity"`.

- ...:

  Arguments passed to the corresponding estimation function.

## Value

An object of class `epi_loss`.

## Examples

``` r
estimate_loss(
  type = "mortality",
  animals = 100,
  mortality = 5,
  value = 10000
)
#> 
#> EpiLossR
#> -----------------------------
#> Measure : Mortality Loss 
#> Estimate: 50,000 
#> Unit    : Currency 

estimate_loss(
  type = "morbidity",
  affected = 20,
  duration = 10,
  daily_loss = 100,
  treatment_cost = 5000
)
#> 
#> EpiLossR
#> -----------------------------
#> Measure : Morbidity Loss 
#> Estimate: 25,000 
#> Unit    : Currency 
```
