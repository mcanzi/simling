# Hayes & Londe (2006), Phonology 23(1), 59-104, Table III;
# Hayes, Zuraw, Siptár & Londe (2009), Language 85(4), 822-863.
source("data-raw/helpers.R")

set.seed(5004)
stem_types <- tribble(
  ~stem_type, ~n_neutral, ~last_vowel, ~p_back,
  "B", 0, "back", 0.99,
  "F", 0, "front rounded", 0.01,
  "N", 1, "high", 0.06,
  "Bi", 1, "high", 0.95,
  "Bé", 1, "mid", 0.38,
  "Be", 1, "low", 0.07,
  "BNN", 2, "low", 0.02
)

items <- stem_types |>
  uncount(12) |>
  mutate(item = id_codes("i", row_number()),
         i0 = rnorm(n(), 0, 0.4))

participants <- tibble(participant = id_codes("P", 1:50),
                       p0 = rnorm(50, 0, 0.5))

hungarian_harmony <- crossing(participants, items) |>
  mutate(suffix = if_else(rbinom(n(), 1, plogis(qlogis(p_back) + p0 + i0)) == 1,
                          "back", "front")) |>
  select(participant, item, stem_type, n_neutral, last_vowel, suffix)

hungarian_harmony <- hungarian_harmony |>
  mutate(across(where(is.character), radix_factor),
         stem_type = factor(stem_type, levels = stem_types$stem_type),
         last_vowel = factor(last_vowel, levels = c("back", "front rounded", "high", "mid", "low")),
         suffix = factor(suffix, levels = c("back", "front")))

hungarian_harmony <- hungarian_harmony |>
  mutate(across(where(is.factor), \(f) factor(f, levels = levels(f), labels = enc2utf8(levels(f)))),
         across(c(n_neutral), as.integer))

usethis::use_data(hungarian_harmony, overwrite = TRUE)
