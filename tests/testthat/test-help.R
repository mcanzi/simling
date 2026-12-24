root <- test_path("..", "..")
help_pages <- if (file.exists(file.path(root, "_pkgdown.yml"))) {
  tools::Rd_db(dir = root)
} else {
  tools::Rd_db("simling")
}

rd_part <- function(rd, tag) {
  rd[vapply(rd, function(part) identical(attr(part, "Rd_tag"), tag), logical(1))]
}

rd_text <- function(rd) {
  gsub("\\s+", " ", paste(as.character(structure(rd, class = "Rd")), collapse = ""))
}

help_format <- function(name) {
  rd_part(help_pages[[paste0(name, ".Rd")]], "\\format")[[1]]
}

documented_columns <- function(name) {
  items <- rd_part(rd_part(help_format(name), "\\describe")[[1]], "\\item")
  columns <- strsplit(vapply(items, function(item) rd_text(item[[1]]), character(1)), ", ")
  texts <- vapply(items, function(item) rd_text(item[[2]]), character(1))
  stats::setNames(rep(texts, lengths(columns)), unlist(columns))
}

column_texts <- lapply(stats::setNames(datasets, datasets), documented_columns)

codes <- function(text) {
  found <- regmatches(text, gregexpr("(?<=\\\\code\\{|\\\\verb\\{)[^}]*", text, perl = TRUE))[[1]]
  gsub("\"", "", grep("\\u", found, fixed = TRUE, invert = TRUE, value = TRUE))
}

example_code <- function(name) {
  path <- tempfile(fileext = ".R")
  on.exit(unlink(path))
  tools::Rd2ex(help_pages[[paste0(name, ".Rd")]], path, commentDonttest = FALSE)
  parse(path, encoding = "UTF-8")
}

test_that("help pages give the size and the columns of the data", {
  for (d in datasets) {
    x <- data_sets[[d]]
    expect_match(rd_text(help_format(d)),
                 sprintf("A tibble with %d rows and %d columns", nrow(x), ncol(x)), label = d)
    expect_identical(names(column_texts[[d]]), names(x), label = d)
  }
})

test_that("help pages give the levels of the factors", {
  for (d in datasets) {
    for (column in names(Filter(is.factor, data_sets[[d]]))) {
      text <- column_texts[[d]][[column]]
      levels <- levels(data_sets[[d]][[column]])
      expected <- if (grepl("e.g.", text, fixed = TRUE)) {
        character()
      } else if (grepl("\\} to \\\\(code|verb)\\{", text)) {
        levels[c(1, length(levels))]
      } else if (grepl("\\code{\"", text, fixed = TRUE)) {
        levels
      } else {
        next
      }
      expect_identical(setdiff(codes(text), levels), character(), label = paste(d, column))
      expect_identical(setdiff(expected, codes(text)), character(), label = paste(d, column))
    }
  }
})

test_that("numeric columns lie in the ranges that the help pages give", {
  range_pattern <- "(-?[0-9][0-9,]*(?:\\.[0-9]+)?) to (-?[0-9][0-9,]*(?:\\.[0-9]+)?)"
  for (d in datasets) {
    for (column in names(Filter(is.numeric, data_sets[[d]]))) {
      text <- column_texts[[d]][[column]]
      found <- regmatches(text, regexec(range_pattern, text, perl = TRUE))[[1]]
      if (length(found) == 0) next
      limits <- as.numeric(gsub(",", "", found[2:3]))
      values <- range(data_sets[[d]][[column]], na.rm = TRUE)
      expect_true(values[1] >= limits[1] && values[2] <= limits[2], label = paste(d, column))
    }
  }
})

test_that("help pages say when values are missing", {
  for (d in datasets[vapply(data_sets, anyNA, logical(1))]) {
    expect_match(rd_text(help_pages[[paste0(d, ".Rd")]]), "missing|\\\\code\\{NA\\}", label = d)
  }
})

test_that("the values that ?messy_export shows occur in it", {
  for (column in names(Filter(is.character, messy_export))) {
    found <- vapply(codes(column_texts$messy_export[[column]]), function(code) {
      any(grepl(code, messy_export[[column]], fixed = TRUE))
    }, logical(1))
    expect_true(all(found), label = column)
  }
})

test_that("examples show the result of every line inside an if block", {
  for (d in datasets) {
    for (line in as.list(example_code(d))) {
      if (!is.call(line) || !identical(line[[1]], as.name("if"))) next
      hidden <- head(as.list(line[[3]])[-1], -1)
      calls <- vapply(hidden, function(call) deparse(call[[1]]), character(1))
      expect_identical(setdiff(calls, c("<-", "print", "plot", "set.seed")), character(), label = d)
    }
  }
})
