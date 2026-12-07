scripts <- setdiff(list.files("data-raw", pattern = "\\.R$", full.names = TRUE),
                   c("data-raw/make_all.R", "data-raw/docs.R",
                     "data-raw/readme_figure.R", "data-raw/helpers.R"))
purrr::walk(scripts, \(s) sys.source(s, envir = new.env()))
