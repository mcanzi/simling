checksum <- function(x) {
  values <- lapply(x, function(v) if (is.numeric(v)) sprintf("%.10g", v) else as.character(v))
  text <- c(names(x), vapply(x, typeof, character(1)), unlist(lapply(x, levels)), unlist(values))
  path <- tempfile()
  on.exit(unlink(path))
  writeBin(charToRaw(enc2utf8(paste(text, collapse = "\t"))), path)
  unname(tools::md5sum(path))
}

test_that("the values of the data sets have not changed", {
  sums <- vapply(data_sets, checksum, character(1))
  expect_snapshot(writeLines(paste(datasets, sums)))
})

test_that("every data set is a non-empty tibble", {
  for (x in data_sets) {
    expect_s3_class(x, "tbl_df")
    expect_gt(nrow(x), 0)
  }
})

test_that("names are snake_case and text columns factors, except in messy_export", {
  for (d in setdiff(datasets, "messy_export")) {
    x <- data_sets[[d]]
    expect_true(all(grepl("^[a-z][a-z0-9_]*$", names(x))), label = d)
    expect_false(any(vapply(x, is.character, logical(1))), label = d)
  }
})

test_that("factors have no unused levels", {
  for (x in data_sets) {
    for (col in names(x)[vapply(x, is.factor, logical(1))]) {
      expect_setequal(levels(droplevels(x[[col]])), levels(x[[col]]))
    }
  }
})

test_that("simling_datasets() lists every data set with its true size", {
  sets <- simling_datasets()
  expect_s3_class(sets, "tbl_df")
  expect_setequal(sets$name, datasets)
  expect_false(anyDuplicated(sets$name) > 0)
  expect_s3_class(sets$branch, "factor")
  for (i in seq_len(nrow(sets))) {
    x <- data_sets[[sets$name[i]]]
    expect_identical(sets$rows[i], nrow(x), label = sets$name[i])
    expect_identical(sets$columns[i], ncol(x), label = sets$name[i])
  }
})

test_that("README and pkgdown show what simling_datasets() returns", {
  root <- test_path("..", "..")
  skip_if_not(file.exists(file.path(root, "_pkgdown.yml")))
  sets <- simling_datasets()
  branch <- as.character(sets$branch)

  readme <- readLines(file.path(root, "README.md"), encoding = "UTF-8")
  cells <- do.call(rbind, strsplit(grep("^\\| .* \\| `", readme, value = TRUE), " *\\| *"))[, -1]
  expect_identical(cells[, 1], ifelse(duplicated(branch), "", branch))
  expect_identical(cells[, 2], paste0("`", sets$name, "`"))
  expect_identical(cells[, 3], ifelse(is.na(sets$language), "\u2013", sets$language))
  expect_identical(cells[, 4], format(sets$rows, big.mark = ",", trim = TRUE))
  expect_identical(cells[, 5], sets$response)
  expect_identical(cells[, 6], sets$topic)

  pkgdown <- readLines(file.path(root, "_pkgdown.yml"))
  title <- grepl("^- title: ", pkgdown)
  groups <- split(pkgdown, c("", sub("^- title: ", "", pkgdown[title]))[cumsum(title) + 1])
  listed <- lapply(groups[levels(sets$branch)], function(lines) {
    sub("^  - ", "", grep("^  - ", lines, value = TRUE))
  })
  expect_identical(listed, split(sets$name, sets$branch), ignore_attr = TRUE)
})
