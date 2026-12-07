# Bertinetto & Loporcaro (2005), Journal of the International Phonetic Association 35(2), 131-151;
# Mairano & De Iacovo (2020), Language and Speech 63(3), 608-634;
# towns and coordinates: maps::world.cities (towns over 50,000 inhabitants).
source("data-raw/helpers.R")

set.seed(4009)
towns <- maps::world.cities |>
  filter(country.etc == "Italy", pop > 50000,
         !(long < 10 & lat < 41.5)) |>
  transmute(town = name, lat, long) |>
  arrange(desc(lat)) |>
  mutate(t0 = rnorm(n(), 0, 0.6))

dialect_survey <- towns |>
  crossing(speaker_no = 1:4) |>
  mutate(speaker = str_c(town, speaker_no, sep = "_"),
         age = round(runif(n(), 20, 80)),
         p = plogis(-1.5 + 6 * (lat - 44.1) + t0 + 0.03 * (age - 50)),
         words = 10L,
         degeminated = rbinom(n(), words, p)) |>
  select(town, lat, long, speaker, age, words, degeminated)

dialect_survey <- utf8_columns(dialect_survey)

dialect_survey <- dialect_survey |>
  mutate(across(where(is.character), radix_factor),
         across(c(age), as.integer))

usethis::use_data(dialect_survey, overwrite = TRUE)
