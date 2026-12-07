# Best, Greenwood, Grassly, Herbert, Hickin & Howard (2013), Cortex 49(9), 2345-2357.
source("data-raw/helpers.R")

set.seed(5111)
participants <- tibble(participant = id_codes("P", 1:16),
                       profile = rep(c("phonological", "other"), c(5, 11)),
                       p0 = rnorm(16, -0.45, 0.9),
                       gain = rnorm(16, 1, 0.35),
                       spread = rnorm(16, 0, 0.1))

items <- participants |>
  crossing(item_no = 1:120) |>
  mutate(item = str_c(participant, "_", str_pad(item_no, 3, pad = "0")),
         set = if_else(item_no <= 60, "treated", "untreated"),
         i0 = rnorm(n(), 0, 1.2))

aphasia_naming <- items |>
  crossing(session = c("baseline 1", "baseline 2", "post-therapy")) |>
  mutate(post = session == "post-therapy",
         untreated_gain = if_else(profile == "phonological", 0.7, 0.05) + spread,
         eta = p0 + i0 + post * if_else(set == "treated", gain, untreated_gain),
         correct = rbinom(n(), 1, plogis(eta))) |>
  select(participant, profile, item, set, session, correct)

aphasia_naming <- aphasia_naming |>
  mutate(participant = radix_factor(participant),
         profile = factor(profile, levels = c("other", "phonological")),
         item = radix_factor(item),
         set = factor(set, levels = c("untreated", "treated")),
         session = factor(session, levels = c("baseline 1", "baseline 2", "post-therapy")),
         correct = as.integer(correct)) |>
  arrange(participant, item, session)

usethis::use_data(aphasia_naming, overwrite = TRUE)
