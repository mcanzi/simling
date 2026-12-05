# Marcus et al. (1992), Monographs of the Society for Research in Child Development 57(4);
# Maratsos (2000), Journal of Child Language 27(1), 183-212.
source("data-raw/helpers.R")

set.seed(3008)
children <- tibble(child = id_codes("C", 1:24),
                   c0 = rnorm(24, 0, 0.9))

overregularization <- crossing(children, age = seq(30, 60, by = 6)) |>
  mutate(attempts = rpois(n(), 15 + (age - 30)),
         p = plogis(-3.66 + c0),
         errors = rbinom(n(), attempts, p)) |>
  select(child, age, attempts, errors)

overregularization <- overregularization |>
  mutate(across(where(is.character), radix_factor),
         across(c(age, attempts, errors), as.integer))

usethis::use_data(overregularization, overwrite = TRUE)
