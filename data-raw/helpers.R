library(dplyr)
library(tidyr)
library(stringr)
library(tibble)

radix_factor <- function(x) {
  factor(x, levels = sort(unique(x), method = "radix"))
}

id_codes <- function(prefix, x, width = 2) {
  str_c(prefix, str_pad(x, width, pad = "0"))
}

utf8_columns <- function(data) {
  data |>
    mutate(across(where(is.character), enc2utf8),
           across(where(is.factor), \(f) factor(f, levels = levels(f), labels = enc2utf8(levels(f)))))
}
