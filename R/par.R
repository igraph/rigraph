#' Parameters for the igraph package
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `igraph.options()` was renamed to [igraph_options()] to create a more
#' consistent API.
#' @inheritParams igraph_options
#' @keywords internal
#' @export
igraph.options <- function(...) {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "igraph.options()", "igraph_options()")
  igraph_i_options(...)
} # nocov end

#' Parameters for the igraph package
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `getIgraphOpt()` was renamed to [igraph_opt()] to create a more
#' consistent API.
#' @inheritParams igraph_opt
#' @keywords internal
#' @export
getIgraphOpt <- function(x, default = NULL) {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "getIgraphOpt()", "igraph_opt()")

  if (missing(default)) {
    get_config(igraph_par_key(x), .igraph.pars[[x]])
  } else {
    get_config(igraph_par_key(x), default)
  }
} # nocov end

#   IGraph R package
#   Copyright (C) 2005-2012  Gabor Csardi <csardi.gabor@gmail.com>
#   334 Harvard street, Cambridge, MA 02139 USA
#
#   This program is free software; you can redistribute it and/or modify
#   it under the terms of the GNU General Public License as published by
#   the Free Software Foundation; either version 2 of the License, or
#   (at your option) any later version.
#
#   This program is distributed in the hope that it will be useful,
#   but WITHOUT ANY WARRANTY; without even the implied warranty of
#   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#   GNU General Public License for more details.
#
#   You should have received a copy of the GNU General Public License
#   along with this program; if not, write to the Free Software
#   Foundation, Inc.,  51 Franklin Street, Fifth Floor, Boston, MA
#   02110-1301 USA
#
###################################################################

.igraph.pars <- list(
  "print.vertex.attributes" = FALSE,
  "print.edge.attributes" = FALSE,
  "print.graph.attributes" = FALSE,
  "verbose" = FALSE,
  "graph_attr_combine" = "rename",
  "vertex_attr_combine" = list(name = "concat", "ignore"),
  "edge_attr_combine" = list(weight = "sum", name = "concat", "ignore"),
  "sparsematrices" = TRUE,
  "add.params" = TRUE,
  "add.vertex.names" = TRUE,
  "dend.plot.type" = "auto",
  "print.full" = "auto",
  "annotate.plot" = FALSE,
  "auto.print.lines" = 10,
  "return.vs.es" = TRUE,
  "print.id" = TRUE,
  "print.style" = "cli"
)

# The pkgconfig key an option is stored under.
# It carries the package name,
# so that flavors loaded side by side keep their options apart,
# as they already keep the C state behind `verbose`.
igraph_par_key <- function(x) {
  paste0(get_package_name(), "::", x)
}

# Option keys that were renamed to snake_case. Reading or setting an option by
# its old dotted name still works, but maps to the canonical key and emits a
# soft-deprecation.
.igraph.pars.aliases <- c(
  "graph.attr.comb" = "graph_attr_combine",
  "vertex.attr.comb" = "vertex_attr_combine",
  "edge.attr.comb" = "edge_attr_combine"
)

# Map any deprecated option names in `x` to their canonical keys, warning once
# per deprecated name encountered.
#
# `user_env` must be the environment of whoever spelled the option name -- it
# is what `deprecate_soft()` consults to decide whether the deprecation is
# worth reporting. Its default would resolve to a frame inside igraph, which
# marks every alias use as indirect and emits nothing, so the public entry
# points pass their own caller down.
igraph_normalize_par_name <- function(x, user_env = rlang::caller_env(2)) {
  for (i in seq_along(x)) {
    new <- unname(.igraph.pars.aliases[x[i]])
    if (!is.na(new)) {
      lifecycle::deprecate_soft(
        "3.0.0",
        I(paste0("The igraph option `", x[i], "`")),
        I(paste0("the `", new, "` option")),
        user_env = user_env
      )
      x[i] <- new
    }
  }
  x
}

igraph.pars.set.verbose <- function(verbose) {
  if (is.logical(verbose)) {
    .Call(Rx_igraph_set_verbose, verbose)
  } else if (is.character(verbose)) {
    if (!verbose %in% c("tk", "tkconsole")) {
      cli::cli_abort("Unknown {.arg verbose} value.")
    }
    if (verbose %in% c("tk", "tkconsole")) {
      if (!capabilities()[["X11"]]) {
        cli::cli_abort("X11 not available.")
      }
      if (!requireNamespace("tcltk", quietly = TRUE)) {
        cli::cli_abort("tcltk package not available.")
      }
    }
    .Call(Rx_igraph_set_verbose, TRUE)
  } else {
    cli::cli_abort("{.arg verbose} should be a logical or character scalar.")
  }
  verbose
}

igraph.pars.callbacks <- list("verbose" = igraph.pars.set.verbose)

## This is based on 'sm.options' in the 'sm' package

#' Parameters for the igraph package
#'
#' igraph has some parameters which (usually) affect the behavior of many
#' functions. These can be set for the whole session via `igraph_options()`.
#'
#' The parameter values set via a call to the `igraph_options()` function
#' will remain in effect for the rest of the session, affecting the subsequent
#' behaviour of the other functions of the `igraph` package for which the
#' given parameters are relevant.
#'
#' This offers the possibility of customizing the functioning of the
#' `igraph` package, for instance by insertions of appropriate calls to
#' `igraph_options()` in a load hook for package \pkg{igraph}.
#'
#' The currently used parameters in alphabetical order:
#' \describe{
#'     \item{add.params}{
#'       Logical scalar, whether to add model parameter to the graphs
#'       that are created by the various graph constructors.
#'       By default it is `TRUE`.
#'     }
#'     \item{add.vertex.names}{
#'       Logical scalar, whether to add vertex names to node level indices,
#'       like degree, betweenness scores, etc.
#'       By default it is `TRUE`.
#'     }
#'     \item{annotate.plot}{
#'       Logical scalar, whether to annotate igraph plots
#'       with the graph's name (`name` graph attribute, if present) as `main`,
#'       and with the number of vertices and edges as `xlab`.
#'       Defaults to `FALSE`.
#'     }
#'     \item{dend.plot.type}{
#'       The plotting function to use when plotting community structure dendrograms via [plot_dendrogram()].
#'       Possible values are \sQuote{auto} (the default), \sQuote{phylo}, \sQuote{hclust} and \sQuote{dendrogram}.
#'       See [plot_dendrogram()] for details.
#'     }
#'     \item{edge_attr_combine}{
#'       Specifies what to do with the edge attributes if the graph is modified.
#'       The default value is `list(weight="sum", name="concat", "ignore")`.
#'       See [attribute.combination()] for details on this. The former dotted
#'       name `edge.attr.comb` still works but is soft-deprecated.
#'     }
#'     \item{graph_attr_combine}{
#'       Specifies what to do with the graph attributes when graphs are
#'       combined, e.g. via [union()], [intersection()], [disjoint_union()]
#'       or [compose()]. The default value is `"rename"`, which resolves any
#'       name clash by appending `_1`, `_2`, ... suffixes.
#'       See [attribute.combination()] for details on this.
#'     }
#'     \item{print.edge.attributes}{
#'       Logical constant, whether to print edge attributes when printing graphs.
#'       Defaults to `FALSE`.
#'     }
#'     \item{print.full}{
#'       Logical scalar, whether [print.igraph()] should show the graph structure as well,
#'       or only a summary of the graph.
#'     }
#'     \item{print.graph.attributes}{
#'       Logical constant, whether to print graph attributes when printing graphs. Defaults to `FALSE`.
#'     }
#'     \item{print.vertex.attributes}{
#'       Logical constant, whether to print vertex attributes when printing graphs. Defaults to `FALSE`.
#'     }
#'     \item{print.style}{
#'       Character string controlling the visual style used by
#'       [print.igraph()], [summary.igraph()], [print.igraph.vs()] and
#'       [print.igraph.es()]. Possible values are `"cli"` (default, a
#'       cli-styled output with section rules, Unicode arrows for edges and
#'       typed attribute listings) and `"classic"` (the historical
#'       `IGRAPH ... DNW-` header relied on by tutorials and parsers).
#'     }
#'     \item{return.vs.es}{
#'       `r lifecycle::badge("deprecated")`
#'       Whether functions that return a set or sequence of vertices/edges
#'       should return formal vertex/edge sequence objects.
#'       This option was introduced in igraph version 1.0.0 and defaults to TRUE.
#'       Setting it to `FALSE` is deprecated as of igraph 3.0.0: it was a
#'       performance workaround, and vertex and edge sequences are now about as
#'       fast to create as plain vectors. To get plain vertex or edge IDs, call
#'       `as.integer()` on the result (or `lapply(result, as.integer)` for a
#'       list of sequences); to get vertex names, call [as_ids()].
#'     }
#'     \item{sparsematrices}{
#'       Whether to use the `Matrix` package for (sparse) matrices.
#'       It is recommended, if the user works with larger graphs.
#'     }
#'     \item{verbose}{
#'       Logical constant, whether igraph functions should talk more than minimal.
#'       E.g. if `TRUE` then some functions will use progress bars while computing. Defaults to `FALSE`.
#'     }
#'     \item{vertex_attr_combine}{
#'       Specifies what to do with the vertex attributes if the graph is modified.
#'       The default value is `list(name="concat", "ignore")`.
#'       See [attribute.combination()] for details on this. The former dotted
#'       name `vertex.attr.comb` still works but is soft-deprecated.
#'     }
#'   }
#'
#' @param \dots A list may be given as the only argument, or any number of
#'   arguments may be in the `name=value` form, or no argument at all may be
#'   given. See the Value and Details sections for explanation.
#' @return A list with the old values of the updated parameters, invisibly.
#'   Without any arguments, it returns the values of all options.
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @seealso Similar to [options()]. See [igraph_opt()] to retrieve the
#'   value of a single option.
#' @keywords graphs
#' @examples
#'
#' oldval <- igraph_opt("verbose")
#' igraph_options(verbose = TRUE)
#' layout_with_kk(make_ring(10))
#' igraph_options(verbose = oldval)
#'
#' oldval <- igraph_options(verbose = TRUE, sparsematrices = FALSE)
#' make_ring(10)[]
#' igraph_options(oldval)
#' igraph_opt("verbose")
#'
#' @export
#' @family igraph options
#' @importFrom pkgconfig set_config_in get_config
igraph_options <- function(...) {
  igraph_i_options(..., .user_env = parent.frame())
}

igraph_i_options <- function(
  ...,
  .in = parent.frame(),
  .user_env = parent.frame()
) {
  if (...length() == 0) {
    return(get_all_options())
  }

  ## Short notation
  temp <- list(...)
  if (length(temp) == 1 && is.null(names(temp))) {
    arg <- temp[[1]]

    if (mode(arg) == "character") {
      return(get_all_options()[igraph_normalize_par_name(arg, .user_env)])
    }

    if (mode(arg) != "list") {
      cli::cli_abort("invalid argument: {arg}.")
    }

    temp <- arg
  }

  if (length(temp) == 0) {
    return(get_all_options())
  }

  ## Callbacks
  n <- names(temp)
  if (is.null(n)) {
    cli::cli_abort("options must be given by name.")
  }
  names(temp) <- igraph_normalize_par_name(n, .user_env)
  n <- names(temp)
  # Only `FALSE` is deprecated: `TRUE` is the default and stays valid,
  # so code that restores the previous value does not warn again.
  if (isFALSE(temp[["return.vs.es"]])) {
    lifecycle::deprecate_soft(
      "3.0.0",
      I("Setting the igraph option `return.vs.es` to `FALSE`"),
      details = c(
        i = "Vertex and edge sequences are now about as fast to create as plain vectors.",
        i = "Use `as.integer()` to turn a sequence into IDs, or `as_ids()` to get vertex names."
      ),
      user_env = .user_env
    )
  }
  cb <- intersect(names(igraph.pars.callbacks), n)
  for (cn in cb) {
    temp[[cn]] <- igraph.pars.callbacks[[cn]](temp[[cn]])
  }

  ## Old values
  old <- lapply(names(temp), igraph_opt)
  names(old) <- names(temp)

  ## Set them
  names(temp) <- igraph_par_key(names(temp))
  do.call(set_config_in, c(temp, list(.in = .in)))
  invisible(old)
}

local_igraph_options <- function(..., .in = parent.frame()) {
  old <- igraph_options(..., .in = .in)
  withr::defer(restore_igraph_options(old), envir = .in)
  invisible()
}

# Put back the values that `igraph_options()` returned. Restoring is not a new
# use of an option, so it raises no deprecation; the names are canonical
# already, so no alias deprecation is lost either.
restore_igraph_options <- function(old) {
  rlang::with_options(lifecycle_verbosity = "quiet", igraph_options(old))
}

#' @importFrom pkgconfig set_config get_config
get_all_options <- function() {
  res <- lapply(names(.igraph.pars), function(n) {
    nn <- igraph_par_key(n)
    get_config(nn, fallback = .igraph.pars[[n]])
  })

  names(res) <- names(.igraph.pars)
  res
}

#' Query a single igraph parameter
#'
#' Retrieve the current value of one igraph option set via
#' [igraph_options()].
#'
#' @param x A character string holding an option name.
#' @inheritParams rlang::args_dots_empty
#' @param default If the specified option is not set in the options list, this
#'   value is returned. This facilitates retrieving an option and checking
#'   whether it is set and setting it separately if not.
#' @return The current value set for option `x`, or `NULL` if the option is
#'   unset.
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @seealso Similar to [getOption()]. See [igraph_options()] to set options.
#' @keywords graphs
#' @examples
#' oldval <- igraph_opt("verbose")
#' igraph_options(verbose = TRUE)
#' layout_with_kk(make_ring(10))
#' igraph_options(verbose = oldval)
#' @export
#' @family igraph options
igraph_opt <- function(
  x,
  ...,
  default = NULL
) {
  # BEGIN GENERATED ARG_HANDLE: igraph_opt, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: igraph_opt(x, default)
    .old_signature <- function(default, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn igraph_opt}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn igraph_opt}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(default)) base::c(default = "default")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(default)) "default"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("default")[base::pmatch(.arg_tags, base::c("default"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `igraph_opt()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  igraph_opt(", base::paste(base::c("x", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    igraph_opt(", base::paste(base::c("x", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  x <- igraph_normalize_par_name(x, parent.frame())
  if (missing(default)) {
    get_config(igraph_par_key(x), .igraph.pars[[x]])
  } else {
    get_config(igraph_par_key(x), default)
  }
}


#' Run code with a temporary igraph options setting
#'
#' @param options A named list of the options to change.
#' @param code The code to run.
#' @return The result of the `code`.
#'
#' @export
#' @family igraph options
#' @examples
#' with_igraph_opt(
#'   list(sparsematrices = FALSE),
#'   make_ring(10)[]
#' )
#' igraph_opt("sparsematrices")
with_igraph_opt <- function(options, code) {
  # The caller's frame, so that deprecations see who set the option.
  # A deprecation may be an error, raised before anything is set: register
  # the restore only once there is something to restore.
  old <- igraph_i_options(options, .user_env = parent.frame())
  on.exit(restore_igraph_options(old))
  force(code)
}
