test_that("flir_names_that_bind_to() leaves out ambiguous abbreviations", {
  formals <- c("graph", "min", "max", "maximal")
  expect_equal(flir_names_that_bind_to("min", formals), c("mi", "min"))
  expect_equal(flir_names_that_bind_to("max", formals), "max")
  expect_equal(
    flir_names_that_bind_to("maximal", formals),
    c("maxi", "maxim", "maxima", "maximal")
  )
})

test_that("flir_write_rules() writes one rule per moved formal", {
  skip_if_not_installed("whisker")
  dir <- withr::local_tempdir()
  path <- flir_write_rules(dir, "simplify")
  expect_equal(basename(path), "migrate-3.0.0-simplify.yml")
  lines <- readLines(path)
  expect_equal(
    sum(lines == "---") + 1L,
    length(flir_migrations$simplify$recover_old)
  )
  expect_snapshot(flir_write_rules(dir, "not_migrated"), error = TRUE)
})

test_that("flir_require_version() edits only the line naming igraph", {
  local_description <- function(lines) {
    path <- withr::local_tempfile(.local_envir = parent.frame())
    writeLines(lines, path)
    path
  }
  require_3 <- function(path) {
    suppressMessages(flir_require_version(path, numeric_version("3.0.0")))
    readLines(path)
  }

  path <- local_description(c("Package: a", "Imports:", "    cli,", "    igraph,", "    rlang"))
  expect_equal(require_3(path)[[4]], "    igraph (>= 3.0.0),")

  path <- local_description(c("Package: a", "Imports: igraph (>= 1.5.0), cli"))
  expect_equal(require_3(path)[[2]], "Imports: igraph (>= 3.0.0), cli")

  path <- local_description(c("Package: a", "Depends: R (>= 4.1), igraph"))
  expect_equal(require_3(path)[[2]], "Depends: R (>= 4.1), igraph (>= 3.0.0)")

  # A higher minimum stays.
  lines <- c("Package: a", "Imports:", "    igraph (>= 3.1.0)")
  path <- local_description(lines)
  expect_equal(require_3(path), lines)

  # igraph only suggested, or igraphdata: nothing to edit.
  lines <- c("Package: a", "Imports: igraphdata", "Suggests: igraph")
  path <- local_description(lines)
  expect_equal(require_3(path), lines)
})

test_that("migrate_igraph_calls() rewrites a project and requires igraph 3.0.0", {
  skip_if_not_installed("flir")
  skip_if_not_installed("whisker")
  withr::local_envvar(R_USER_CACHE_DIR = withr::local_tempdir())
  project <- withr::local_tempdir()
  dir.create(file.path(project, "R"))
  writeLines(
    c("Package: a", "Imports:", "    igraph"),
    file.path(project, "DESCRIPTION")
  )
  writeLines(
    c(
      "degree(g, V(g), \"out\")",
      "simplify(g, TRUE, TRUE, \"first\")"
    ),
    file.path(project, "R", "a.R")
  )

  lints <- suppressMessages(migrate_igraph_calls(project, fix = FALSE))
  expect_equal(lints$new_name, c("mode", "edge_attr_combine"))
  expect_equal(lints$renamed, c(FALSE, TRUE))

  suppressMessages(migrate_igraph_calls(project))
  expect_equal(
    readLines(file.path(project, "R", "a.R")),
    c(
      "degree(g, V(g), mode = \"out\")",
      "simplify(g, TRUE, TRUE, edge_attr_combine = \"first\")"
    )
  )
  expect_equal(
    readLines(file.path(project, "DESCRIPTION"))[[3]],
    "    igraph (>= 3.0.0)"
  )
})
