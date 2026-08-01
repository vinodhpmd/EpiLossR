# Getting Started with EpiLossR

## Introduction

**EpiLossR** provides standardized tools for estimating direct economic
losses associated with mortality and morbidity in animal diseases.

Version **0.1.0** focuses on two core functions:

- [`mortality_loss()`](../reference/mortality_loss.md)
- [`morbidity_loss()`](../reference/morbidity_loss.md)

These functions return a common S3 object (`epi_loss`) with methods for
printing, summarizing, plotting, and exporting results.

## Mortality Loss

``` r

library(EpiLossR)

mort <- mortality_loss(
  animals = 100,
  mortality = 5,
  value = 10000
)

mort
#> 
#> EpiLossR
#> -----------------------------
#> Measure : Mortality Loss 
#> Estimate: 50,000 
#> Unit    : Currency
```

### Summary

``` r

summary(mort)
#> 
#> EpiLossR Summary
#> ==============================
#> 
#> Measure : Mortality Loss 
#> Estimate: 50,000 
#> Unit    : Currency 
#> 
#> Inputs
#> ------
#> $animals
#> [1] 100
#> 
#> $mortality
#> [1] 5
#> 
#> $value
#> [1] 10000
#> 
#> 
#> Details
#> -------
#> $mortality_rate
#> [1] 0.05
#> 
#> $deaths
#> [1] 5
```

### Plot

``` r

plot(mort)
```

![](getting-started_files/figure-html/unnamed-chunk-3-1.png)

### Convert to Data Frame

``` r

as.data.frame(mort)
#>          Measure Estimate     Unit
#> 1 Mortality Loss    50000 Currency
```

## Morbidity Loss

``` r

morb <- morbidity_loss(
  affected = 20,
  duration = 10,
  daily_loss = 100,
  treatment_cost = 5000
)

morb
#> 
#> EpiLossR
#> -----------------------------
#> Measure : Morbidity Loss 
#> Estimate: 25,000 
#> Unit    : Currency
```

### Summary

``` r

summary(morb)
#> 
#> EpiLossR Summary
#> ==============================
#> 
#> Measure : Morbidity Loss 
#> Estimate: 25,000 
#> Unit    : Currency 
#> 
#> Inputs
#> ------
#> $affected
#> [1] 20
#> 
#> $duration
#> [1] 10
#> 
#> $daily_loss
#> [1] 100
#> 
#> $treatment_cost
#> [1] 5000
#> 
#> 
#> Details
#> -------
#> $production_loss
#> [1] 20000
#> 
#> $treatment_cost
#> [1] 5000
```

### Plot

``` r

plot(morb)
```

![](getting-started_files/figure-html/unnamed-chunk-7-1.png)

### Convert to Data Frame

``` r

as.data.frame(morb)
#>          Measure Estimate     Unit
#> 1 Morbidity Loss    25000 Currency
```

## Session Information

``` r

sessionInfo()
#> R version 4.6.1 (2026-06-24)
#> Platform: x86_64-pc-linux-gnu
#> Running under: Ubuntu 24.04.4 LTS
#> 
#> Matrix products: default
#> BLAS:   /usr/lib/x86_64-linux-gnu/openblas-pthread/libblas.so.3 
#> LAPACK: /usr/lib/x86_64-linux-gnu/openblas-pthread/libopenblasp-r0.3.26.so;  LAPACK version 3.12.0
#> 
#> locale:
#>  [1] LC_CTYPE=C.UTF-8       LC_NUMERIC=C           LC_TIME=C.UTF-8       
#>  [4] LC_COLLATE=C.UTF-8     LC_MONETARY=C.UTF-8    LC_MESSAGES=C.UTF-8   
#>  [7] LC_PAPER=C.UTF-8       LC_NAME=C              LC_ADDRESS=C          
#> [10] LC_TELEPHONE=C         LC_MEASUREMENT=C.UTF-8 LC_IDENTIFICATION=C   
#> 
#> time zone: UTC
#> tzcode source: system (glibc)
#> 
#> attached base packages:
#> [1] stats     graphics  grDevices utils     datasets  methods   base     
#> 
#> other attached packages:
#> [1] EpiLossR_0.1.0
#> 
#> loaded via a namespace (and not attached):
#>  [1] digest_0.6.39     desc_1.4.3        R6_2.6.1          fastmap_1.2.0    
#>  [5] xfun_0.60         cachem_1.1.0      knitr_1.51        htmltools_0.5.9  
#>  [9] rmarkdown_2.31    lifecycle_1.0.5   cli_3.6.6         sass_0.4.10      
#> [13] pkgdown_2.2.1     textshaping_1.0.5 jquerylib_0.1.4   systemfonts_1.3.2
#> [17] compiler_4.6.1    tools_4.6.1       ragg_1.5.2        bslib_0.11.0     
#> [21] evaluate_1.0.5    yaml_2.3.12       otel_0.2.0        jsonlite_2.0.0   
#> [25] rlang_1.3.0       fs_2.1.0
```
