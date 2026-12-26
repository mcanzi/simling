# F2 trajectories of the PRICE diphthong

F2 over the course of the PRICE vowel (as in *price*), 10 tokens from
each of 20 speakers: 10 L1 English and 10 L1 Italian speakers of
English. Italian speakers start higher, end lower and move earlier and
more gradually. For GAMs and GAMMs.

## Usage

``` r
price_f2
```

## Format

A tibble with 2200 rows and 6 columns:

- speaker:

  `S01` to `S20`.

- l1:

  `"English"` or `"Italian"`.

- traj:

  One level per token (`speaker.token`).

- duration:

  Vowel duration in ms, 120 to 300.

- time:

  Normalised time, 0 to 100 in steps of 10.

- f2:

  F2 in Hz.

## Source

`data-raw/price_f2.R`

## Details

True model: a logistic rise from an onset (1250 Hz English, 1320 Hz
Italian) to an offset (2050 / 1900 Hz for a vowel of 250 ms, and 2 Hz
more or less for each ms that it is longer or shorter), with its
midpoint at 62 / 50 and width 8 / 14. By-speaker (SD 60 Hz) and by-token
(SD 40 Hz) intercepts shift the whole curve, and midpoints vary by
speaker (SD 5); residuals are AR(1) with rho 0.6 and innovation SD 30
Hz, so their SD is 37.5 Hz (30 / sqrt(1 - 0.6^2)).

## Examples

``` r
if (requireNamespace("mgcv", quietly = TRUE)) {
  m <- mgcv::bam(f2 ~ l1 + s(time, by = l1) + s(time, speaker, bs = "fs", m = 1),
                 data = price_f2)
  print(summary(m))
  new <- expand.grid(time = c(0, 50, 100), l1 = c("English", "Italian"), speaker = "S01")
  cbind(new, f2 = predict(m, new, exclude = "s(time,speaker)"))
}
#> 
#> Family: gaussian 
#> Link function: identity 
#> 
#> Formula:
#> f2 ~ l1 + s(time, by = l1) + s(time, speaker, bs = "fs", m = 1)
#> 
#> Parametric coefficients:
#>             Estimate Std. Error t value Pr(>|t|)    
#> (Intercept) 1555.403     25.300  61.479   <2e-16 ***
#> l1Italian     -4.785     35.779  -0.134    0.894    
#> ---
#> Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1
#> 
#> Approximate significance of smooth terms:
#>                      edf  Ref.df      F p-value    
#> s(time):l1English  7.999   8.675 314.08  <2e-16 ***
#> s(time):l1Italian  5.473   6.477 122.64  <2e-16 ***
#> s(time,speaker)   66.498 178.000  11.76  <2e-16 ***
#> ---
#> Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1
#> 
#> R-sq.(adj) =  0.909   Deviance explained = 91.2%
#> fREML =  12854  Scale est. = 6406.5    n = 2200
#>   time      l1 speaker       f2
#> 1    0 English     S01 1276.931
#> 2   50 English     S01 1408.882
#> 3  100 English     S01 1991.965
#> 4    0 Italian     S01 1315.532
#> 5   50 Italian     S01 1551.971
#> 6  100 Italian     S01 1780.778
```
