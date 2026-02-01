
<!-- README.md is generated from README.Rmd. Please edit that file -->

# orion

<!-- badges: start -->

<!-- badges: end -->

The goal of orion is to provide R bindings to Lexsi Labs’ Tabular
Foundation Models, Orion-MSP & Orion-BiX.

## Installation

You can install the development version of orion like so:

``` r
pak::pak("frankiethull/orion")
```

## Example

setting up a training & testing dataset for orion models.

``` r
library(orion)
library(rsample)
orion::use_orion_env()

corn_data <- maize::corn_data

corn_splits <- initial_validation_split(corn_data)
train <- training(corn_splits)
validate <- validation(corn_splits)
test <- testing(corn_splits)
```

### Orion-MSP

Classification with Orion-MSP: Multi-Scale Sparse Attention for Tabular
In-Context Learning.

``` r
fit <- orion_msp_fit(
 X = train |> dplyr::select(-type),  y = train$type
)

# Make predictions
predictions <- predict(fit, test |> dplyr::select(-type))
probs <- predict(fit, test |> dplyr::select(-type), type = "proba")

predictions |> head()
#> [1] "Sweet" "Sweet" "Sweet" "Sweet" "Sweet" "Sweet"
```

``` r
probs |> head()
#>              [,1]         [,2]      [,3]
#> [1,] 1.027507e-04 0.0150353620 0.9848619
#> [2,] 7.507426e-05 0.0468856804 0.9530393
#> [3,] 6.580812e-05 0.0012774220 0.9986567
#> [4,] 6.668457e-05 0.0203334019 0.9795999
#> [5,] 2.954801e-05 0.0005362425 0.9994342
#> [6,] 1.901991e-05 0.0005384263 0.9994426
```

### Orion-BiX

Classification with Orion-BiX: Bi-Axial Meta-Learning for Tabular
In-Context Learning.

``` r
fit_bix <- orion_bix_fit(
 X = train |> dplyr::select(-type),  y = train$type
)

# Make predictions
predictions_bix <- predict(fit_bix, test |> dplyr::select(-type))
probs_bix <- predict(fit_bix, test |> dplyr::select(-type), type = "proba")

predictions_bix |> head()
#> [1] "Sweet" "Sweet" "Sweet" "Sweet" "Sweet" "Sweet"
```

``` r
probs_bix |> head()
#>              [,1]         [,2]      [,3]
#> [1,] 3.819109e-06 3.117848e-04 0.9996845
#> [2,] 1.527583e-05 1.020461e-02 0.9897801
#> [3,] 3.088294e-06 1.568304e-05 0.9999813
#> [4,] 1.820512e-06 2.889496e-03 0.9971086
#> [5,] 9.896148e-07 2.266872e-06 0.9999968
#> [6,] 6.547263e-07 3.697516e-06 0.9999956
```
