## -----------------------------------------------------------------------
##
##   IGraph R package
##   Copyright (C) 2014  Gabor Csardi <csardi.gabor@gmail.com>
##   334 Harvard street, Cambridge, MA 02139 USA
##
##   This program is free software; you can redistribute it and/or modify
##   it under the terms of the GNU General Public License as published by
##   the Free Software Foundation; either version 2 of the License, or
##   (at your option) any later version.
##
##   This program is distributed in the hope that it will be useful,
##   but WITHOUT ANY WARRANTY; without even the implied warranty of
##   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
##   GNU General Public License for more details.
##
##   You should have received a copy of the GNU General Public License
##   along with this program; if not, write to the Free Software
##   Foundation, Inc.,  51 Franklin Street, Fifth Floor, Boston, MA
##   02110-1301 USA
##
## -----------------------------------------------------------------------

make_call <- function(f, ..., .args = list()) {
  if (is.character(f)) {
    f <- as.name(f)
  }
  as.call(c(f, ..., .args))
}

do_call <- function(f, ..., .args = list(), .env = parent.frame()) {
  f <- substitute(f)

  call <- make_call(f, ..., .args)
  eval(call, .env)
}

add_class <- function(x, class) {
  if (!inherits(x, class)) {
    class(x) <- c(class(x), class)
  }
  x
}

`%&&%` <- function(lhs, rhs) {
  lres <- withVisible(eval(lhs, envir = parent.frame()))
  if (!is.null(lres$value)) {
    eval(rhs, envir = parent.frame())
  } else {
    if (lres$visible) {
      lres$value
    } else {
      invisible(lres$value)
    }
  }
}

## Grab all arguments of the parent call, in a list

grab_args <- function() {
  envir <- parent.frame()
  func <- sys.function(-1)
  call <- sys.call(-1)
  dots <- match.call(func, call, expand.dots = FALSE)$...
  c(as.list(envir), dots)
}

capitalize <- function(x) {
  x <- tolower(x)
  substr(x, 1, 1) <- toupper(substr(x, 1, 1))
  x
}

address <- function(x) {
  .Call(Rx_igraph_address, x)
}

`%+%` <- function(x, y) {
  stopifnot(is.character(x), is.character(y))
  paste0(x, y)
}

chr <- as.character

drop_null <- function(x) {
  x[!sapply(x, is.null)]
}

# from https://github.com/r-lib/pkgdown/blob/c354aa7e5ea1f9936692494c28c89e5bdd31fc68/R/utils.R#L109
modify_list <- function(x, y) {
  if (is.null(y)) {
    return(x)
  }

  utils::modifyList(x, y)
}

#' Test function to verify error formatting with file and line information
#'
#' @description
#' This is a test function that throws an error from C code with file and line
#' information.
#' The error message should include the source file and line number where the
#' error occurred.
#'
#' @return This function never returns; it always throws an error.
#' @keywords internal
#' @noRd
#' @examples
#' \dontrun{
#' # This will throw an error with source location information
#' test_error_with_source()
#' }
test_error_with_source <- function() {
  .Call(Rx_igraph_test_error_with_source)
}

# The default `mode = "all"` of the analysis functions will change to
# `mode = "out"` in a later 3.x release (#622, #2789).
# Called as `if (missing(mode)) warn_mode_default(graph, "fn")`;
# only a directed graph is affected by the change.
warn_mode_default <- function(graph, fn) {
  if (!is_igraph(graph) || !is_directed(graph)) {
    return(invisible())
  }
  lifecycle::deprecate_soft(
    "3.0.0",
    I(paste0(
      "Relying on the default `mode = \"all\"` of `",
      fn,
      "()` for a directed graph"
    )),
    details = c(
      i = "The default will change to `mode = \"out\"` in a future version.",
      i = "Pass `mode = \"all\"` to keep the current behavior."
    ),
    id = paste0("igraph_mode_default_", fn),
    env = caller_env(),
    user_env = caller_env(2)
  )
}

# The eigenvector centrality functions replaced their logical `directed`
# with `mode`, as the C core did (#3146): `TRUE` followed edge directions
# (`"out"`), `FALSE` ignored them (`"all"`).
# Called as `mode <- directed_to_mode("fn", directed, missing(mode))`.
directed_to_mode <- function(fn, directed, mode_missing) {
  if (!mode_missing) {
    cli::cli_abort(
      "Supply only one of {.arg mode} and {.arg directed} to {.fn {fn}}.",
      call = caller_env()
    )
  }
  directed <- as.logical(directed)
  if (length(directed) != 1 || is.na(directed)) {
    cli::cli_abort(
      "{.arg directed} must be `TRUE` or `FALSE`.",
      call = caller_env()
    )
  }
  mode <- if (directed) "out" else "all"
  lifecycle::deprecate_soft(
    "3.0.0",
    paste0(fn, "(directed = )"),
    paste0(fn, "(mode = )"),
    details = paste0("Use `mode = \"", mode, "\"` instead."),
    env = caller_env(),
    user_env = caller_env(2)
  )
  mode
}

# Constructors that can build either kind of graph will default to an
# undirected one in a later 3.x release (#519, #2789).
# Called as `if (missing(directed)) warn_directed_default("fn")`,
# or with `arg = "mode"` for constructors that spell directedness as a mode.
warn_directed_default <- function(
  fn,
  arg = "directed",
  old = "TRUE",
  new = "FALSE"
) {
  lifecycle::deprecate_soft(
    "3.0.0",
    I(paste0("Relying on the default `", arg, " = ", old, "` of `", fn, "()`")),
    details = c(
      i = paste0(
        "The default will change to `",
        arg,
        " = ",
        new,
        "` in a future version."
      ),
      i = paste0("Pass `", arg, " = ", old, "` to keep the current behavior.")
    ),
    id = paste0("igraph_directed_default_", fn),
    env = caller_env(),
    user_env = caller_env(2)
  )
}
