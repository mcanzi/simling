source("data-raw/helpers.R")

set.seed(21)
n_subj <- 20
n_item <- 40

z0 <- rnorm(n_subj)
z1 <- rnorm(n_subj)
participants <- tibble(participant = id_codes("P", 1:n_subj),
                       u0 = 0.11 * z0,
                       u1 = 0.025 * (-0.6 * z0 + sqrt(1 - 0.36) * z1))
words <- tibble(word = id_codes("w", 1:n_item),
                log_freq = round(runif(n_item, 1, 6), 2),
                w0 = rnorm(n_item, 0, 0.045)) |>
  mutate(freq_c = log_freq - mean(log_freq))

lexical_decision <- crossing(participants, words) |>
  mutate(rt = round(exp(6.47 + u0 + w0 + (-0.045 + u1) * freq_c + rnorm(n(), 0, 0.075)))) |>
  select(participant, word, log_freq, freq_c, rt)

lexical_decision <- lexical_decision |>
  mutate(across(where(is.character), radix_factor))

usethis::use_data(lexical_decision, overwrite = TRUE)
