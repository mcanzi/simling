source("data-raw/helpers.R")

set.seed(1)
n_part <- 30
n_word <- 60

participants <- tibble(participant = id_codes("P", 1:n_part),
                       u0 = rnorm(n_part, 0, 0.8),
                       u1 = rnorm(n_part, 0, 0.3))
words <- tibble(word = id_codes("w", 1:n_word),
                log_freq = round(runif(n_word, 1, 6), 2),
                w0 = rnorm(n_word, 0, 0.5)) |>
  mutate(freq_c = log_freq - mean(log_freq))

lexical_accuracy <- crossing(participants, words) |>
  mutate(logit = 1.5 + u0 + w0 + (0.8 + u1) * freq_c,
         correct = rbinom(n(), size = 1, prob = plogis(logit))) |>
  select(participant, word, log_freq, freq_c, correct)

lexical_accuracy <- lexical_accuracy |>
  mutate(across(where(is.character), radix_factor))

usethis::use_data(lexical_accuracy, overwrite = TRUE)
