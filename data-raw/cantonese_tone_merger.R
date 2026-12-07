# Mok, Zuo & Wong (2013), Language Variation and Change 25(3), 341-370.
source("data-raw/helpers.R")

set.seed(4006)
speakers <- tibble(speaker = id_codes("S", 1:90),
                   age = round(c(runif(45, 18, 25.5), runif(45, 25.5, 74.5))),
                   gender = sample(rep(c("female", "male"), 45))) |>
  mutate(merger = rbinom(n(), 1, 0.22 * plogis((30 - age) / 4)),
         s0 = rnorm(n(), 0, 0.6))
words <- tibble(word = id_codes("w", 1:20),
                tone = rep(c("T2", "T5"), each = 10),
                log_freq = round(runif(20, 1, 5), 2))

cantonese_tone_merger <- crossing(speakers, words) |>
  mutate(target = case_when(merger == 1 ~ 5.2 + if_else(tone == "T2", 0.2, -0.2),
                            tone == "T2" ~ 7,
                            TRUE ~ 3.5),
         rise = round(target + s0 + rnorm(n(), 0, 0.9), 2)) |>
  select(speaker, age, gender, word, tone, log_freq, rise)

cantonese_tone_merger <- cantonese_tone_merger |>
  mutate(across(where(is.character), radix_factor),
         across(c(age), as.integer))

usethis::use_data(cantonese_tone_merger, overwrite = TRUE)
