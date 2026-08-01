# Estimate Morbidity Loss

Calculates the economic loss associated with morbidity in animals.

## Usage

``` r
morbidity_loss(affected, duration, daily_loss, treatment_cost = 0)
```

## Arguments

- affected:

  Number of affected animals.

- duration:

  Average duration of illness (days).

- daily_loss:

  Average production loss per animal per day.

- treatment_cost:

  Total treatment cost.

## Value

An object of class `epi_loss`.

## Examples

``` r
morbidity_loss(
  affected = 20,
  duration = 14,
  daily_loss = 250,
  treatment_cost = 5000
)
#> 
#> EpiLossR
#> -----------------------------
#> Measure : Morbidity Loss 
#> Estimate: 75,000 
#> Unit    : Currency 
```
