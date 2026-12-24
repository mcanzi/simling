datasets <- sort(utils::data(package = "simling")$results[, "Item"], method = "radix")
data_sets <- lapply(stats::setNames(datasets, datasets), get, envir = asNamespace("simling"))
