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

#' Compute local scan statistics on graphs
#'
#' The scan statistic is a summary of the locality statistics that is
#' computed from the local neighborhood of each vertex. The
#' `local_scan()` function computes the local statistics for each vertex
#' for a given neighborhood size and the statistic function.
#'
#' See the given reference below for the details on the local scan
#' statistics.
#'
#' `local_scan()` calculates exact local scan statistics.
#'
#' If `graph_them` is `NULL`, then `local_scan()` computes the
#' \sQuote{us} variant of the scan statistics.  Otherwise,
#' `graph_them` should be an igraph object and the \sQuote{them}
#' variant is computed using `graph_us` to extract the neighborhood
#' information, and applying `FUN` on these neighborhoods in
#' `graph_them`.
#'
#' @param graph_us,graph An igraph object, the graph for which the scan
#'   statistics will be computed
#' @param graph.us `r lifecycle::badge("deprecated")` Use `graph_us` instead.
#' @param graph_them An igraph object on which the \sQuote{them} statistics is computed,
#'   i.e. the neighborhoods calculated from `graph_us` are evaluated on `graph_them`.
#'   Default: `NULL`.
#' @param graph.them `r lifecycle::badge("deprecated")` Use `graph_them` instead.
#' @param k An integer scalar, the size of the local neighborhood for each
#'   vertex. Should be non-negative.
#' @param FUN Character, a function name, or a function object itself, for
#'   computing the local statistic in each neighborhood. If `NULL`(the
#'   default value), `ecount()` is used for unweighted graphs (if
#'   `weighted=FALSE`) and a function that computes the sum of edge
#'   weights is used for weighted graphs (if `weighted=TRUE`). This
#'   argument is ignored if `k` is zero.
#' @param weighted Logical, TRUE if the edge weights should be used
#'   for computation of the scan statistic. If TRUE, the graph should be
#'   weighted, or `weights` must be given.  Note that this argument is ignored if `FUN` is not
#'   `NULL`, `"ecount"` and `"sumweights"`.
#' @param mode Character scalar, the kind of neighborhoods to use for the
#'   calculation. One of \sQuote{`out`}, \sQuote{`in`},
#'   \sQuote{`all`} or \sQuote{`total`}. This argument is ignored
#'   for undirected graphs.
#' @param neighborhoods A list of neighborhoods, one for each vertex, or
#'   `NULL`. If it is not `NULL`, then the function is evaluated on
#'   the induced subgraphs specified by these neighborhoods.
#'
#'   In theory this could be useful if the same `graph_us` graph is used
#'   for multiple `graph_them` arguments. Then the neighborhoods can be
#'   calculated on `graph_us` and used with multiple graphs. In
#'   practice, this is currently slower than simply using `graph_them`
#'   multiple times.
#' @param weights Numeric vector, edge weights to use for the scan instead of
#'   the `weight` edge attribute.
#'   Unlike in most other functions, weights are used only with
#'   `weighted = TRUE`, and ignored otherwise.
#'   If `NULL` (the default) the `weight` edge attribute is used.
#'   If `NA`, the weights are ignored, and the scan is unweighted even if
#'   `weighted = TRUE`.
#'   See [is_weighted()] for how igraph functions use `weights`.
#' @param \dots Arguments passed to `FUN`, the function that computes
#'   the local statistics.
#' @return For `local_scan()` typically a numeric vector containing the
#'   computed local statistics for each vertex. In general a list or vector
#'   of objects, as returned by `FUN`.
#'
#' @references Priebe, C. E., Conroy, J. M., Marchette, D. J., Park,
#'   Y. (2005).  Scan Statistics on Enron Graphs. *Computational and
#'   Mathematical Organization Theory*.
#'
#' @family scan statistics
#' @export
#' @examples
#' pair <- sample_correlated_gnp_pair(n = 10^3, corr = 0.8, p = 0.1)
#' local_0_us <- local_scan(graph_us = pair$graph1, k = 0)
#' local_1_us <- local_scan(graph_us = pair$graph1, k = 1)
#'
#' local_0_them <- local_scan(
#'   graph_us = pair$graph1,
#'   graph_them = pair$graph2, k = 0
#' )
#' local_1_them <- local_scan(
#'   graph_us = pair$graph1,
#'   graph_them = pair$graph2, k = 1
#' )
#'
#' Neigh_1 <- neighborhood(pair$graph1, order = 1)
#' local_1_them_nhood <- local_scan(
#'   graph_us = pair$graph1,
#'   graph_them = pair$graph2,
#'   neighborhoods = Neigh_1
#' )
local_scan <- function(
  graph_us,
  graph_them = NULL,
  k = 1,
  FUN = NULL,
  weighted = FALSE,
  mode = c("out", "in", "all"),
  neighborhoods = NULL,
  weights = NULL,
  ...,
  graph.us = deprecated(),
  graph.them = deprecated()
) {
  # BEGIN GENERATED ARG_HANDLE: local_scan, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (!base::missing(graph.us) || !base::missing(graph.them)) {
    # Pre-3.0.0 signature: local_scan(graph.us, graph.them, k, FUN, weighted, mode, neighborhoods, weights)
    .legacy_signature <- function(graph.us, graph.them, k, FUN, weighted, mode, neighborhoods, weights, ...) {
      base::list(env = base::environment(), n_extra = ...length(), extra = base::as.character(base::names(base::substitute(...()))), recovered = base::c(
        if (!base::missing(graph.us)) base::c(graph_us = "graph.us"),
        if (!base::missing(graph.them)) base::c(graph_them = "graph.them"),
        if (!base::missing(k)) base::c(k = "k"),
        if (!base::missing(FUN)) base::c(FUN = "FUN"),
        if (!base::missing(weighted)) base::c(weighted = "weighted"),
        if (!base::missing(mode)) base::c(mode = "mode"),
        if (!base::missing(neighborhoods)) base::c(neighborhoods = "neighborhoods"),
        if (!base::missing(weights)) base::c(weights = "weights")
      ))
    }
    .arg_call <- base::sys.call()
    .arg_call[[1L]] <- .legacy_signature
    .arg_handle <- base::eval(.arg_call, base::parent.frame())
    .arg_extra <- .arg_handle$extra
    if (base::length(.arg_extra) < .arg_handle$n_extra) .arg_extra <- base::rep("", .arg_handle$n_extra)
    .arg_explicit <- base::c("graph_us", "graph_them", "k", "FUN", "weighted", "mode", "neighborhoods", "weights", "graph.us", "graph.them")[base::pmatch(.arg_extra, base::c("graph_us", "graph_them", "k", "FUN", "weighted", "mode", "neighborhoods", "weights", "graph.us", "graph.them"), duplicates.ok = TRUE)]
    if (base::sum(base::is.na(.arg_explicit)) != ...length()) cli::cli_abort(base::c("Can't match this call to the pre-3.0.0 signature of {.fn local_scan}.", i = "Name its arguments."))
    .arg_explicit <- .arg_explicit[!base::is.na(.arg_explicit)]
    .arg_recovered <- .arg_handle$recovered
    .arg_names <- base::names(.arg_recovered)
    .arg_conflict <- base::intersect(.arg_names, .arg_explicit)
    if (base::length(.arg_conflict) > 0L) {
      .arg_conflict <- .arg_conflict[[1L]]
      .arg_via <- .arg_recovered[[.arg_conflict]]
      cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn local_scan} was supplied more than once.", i = if (base::is.element(.arg_via, base::names(.arg_call))) "It was also supplied via its legacy name {.arg {(.arg_via)}}." else "It was also passed by position, as {.arg {(.arg_via)}} of the old signature."))
    }
    for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
    if (!base::missing(graph.us)) lifecycle::deprecate_soft("3.0.0", "local_scan(graph.us = )", "local_scan(graph_us = )")
    if (!base::missing(graph.them)) lifecycle::deprecate_soft("3.0.0", "local_scan(graph.them = )", "local_scan(graph_them = )")
  }
  # END GENERATED ARG_HANDLE

  ## Must be igraph object
  stopifnot(is_igraph(graph_us))

  ## Must be NULL or igraph object
  stopifnot(is.null(graph_them) || is_igraph(graph_them))

  ## If given, number of vertices must match
  stopifnot(is.null(graph_them) || vcount(graph_them) == vcount(graph_us))

  ## k must be non-negative integer
  stopifnot(length(k) == 1, k >= 0, trunc(k) == k)

  ## Must be NULL or a function
  stopifnot(
    is.null(FUN) || is.function(FUN) || (is.character(FUN) && length(FUN) == 1)
  )

  ## Logical
  stopifnot(is.logical(weighted), length(weighted) == 1)

  # `weights = NA` ignores the weights, as elsewhere in igraph
  if (length(weights) > 0 && all(is.na(weights))) {
    weighted <- FALSE
    weights <- NULL
  }

  ## If weighted without explicit weights, then the graph(s) must be weighted
  stopifnot(
    !weighted ||
      !is.null(weights) ||
      (is_weighted(graph_us) &&
        (is.null(graph_them) ||
          is_weighted(graph_them)))
  )

  # Check weight parameter only if weighted=TRUE
  if (weighted && !is.null(weights)) {
    stopifnot(is.numeric(weights))
    if (!is.null(graph_them)) {
      stopifnot(length(weights) == ecount(graph_them))
    } else {
      stopifnot(length(weights) == ecount(graph_us))
    }
  }

  ## Check if 'neighborhoods' makes sense
  if (!is.null(neighborhoods)) {
    stopifnot(is.list(neighborhoods))
    stopifnot(length(neighborhoods) == vcount(graph_us))
  }
  if (!is.null(neighborhoods) && k == 0) {
    cli::cli_warn("{.arg neighborhoods} ignored for {.code k=0}.")
    neighborhoods <- NULL
  }

  ## Check mode argument
  mode <- igraph_match_arg(mode)

  sumweights <- function(g) sum(E(g)$weight)

  if (is.null(FUN)) {
    FUN <- if (weighted) "sumweights" else "ecount"
  }

  # Only use weights if weighted=TRUE
  edge_weights <- if (weighted) {
    if (!is.null(weights)) {
      as.numeric(weights)
    } else if (!is.null(graph_them)) {
      as.numeric(E(graph_them)$weight)
    } else {
      as.numeric(E(graph_us)$weight)
    }
  } else {
    # Use numeric(0) instead of NULL to prevent _impl from auto-fetching weights
    numeric(0)
  }

  res <- if (is.null(graph_them)) {
    if (!is.null(neighborhoods)) {
      if (is.character(FUN) && FUN %in% c("ecount", "sumweights")) {
        local_scan_neighborhood_ecount_impl(
          graph = graph_us,
          weights = edge_weights,
          neighborhoods = neighborhoods
        )
      } else {
        sapply(
          lapply(neighborhoods, induced_subgraph, graph = graph_us),
          FUN,
          ...
        )
      }
    } else {
      ## scan-0
      if (k == 0) {
        local_scan_0_impl(
          graph = graph_us,
          weights = edge_weights,
          mode = mode
        )

        ## scan-1, ecount
      } else if (
        k == 1 && is.character(FUN) && FUN %in% c("ecount", "sumweights")
      ) {
        local_scan_1_ecount_impl(
          graph = graph_us,
          weights = edge_weights,
          mode = mode
        )

        ## scan-k, ecount
      } else if (is.character(FUN) && FUN %in% c("ecount", "sumweights")) {
        local_scan_k_ecount_impl(
          graph = graph_us,
          k = k,
          weights = edge_weights,
          mode = mode
        )

        ## General
      } else {
        sapply(
          make_ego_graph(graph_us, order = k, V(graph_us), mode = mode),
          FUN,
          ...
        )
      }
    }
  } else {
    if (!is.null(neighborhoods)) {
      neighborhoods <- lapply(neighborhoods, as.vector)
      if (is.character(FUN) && FUN %in% c("ecount", "sumweights")) {
        local_scan_neighborhood_ecount_impl(
          graph = graph_them,
          weights = edge_weights,
          neighborhoods = neighborhoods
        )
      } else {
        sapply(
          lapply(neighborhoods, induced_subgraph, graph = graph_them),
          FUN,
          ...
        )
      }
    } else {
      ## scan-0
      if (k == 0) {
        local_scan_0_them_impl(
          us = graph_us,
          them = graph_them,
          weights_them = edge_weights,
          mode = mode
        )

        ## scan-1, ecount
      } else if (
        k == 1 && is.character(FUN) && FUN %in% c("ecount", "sumweights")
      ) {
        local_scan_1_ecount_them_impl(
          us = graph_us,
          them = graph_them,
          weights_them = edge_weights,
          mode = mode
        )

        ## scan-k, ecount
      } else if (is.character(FUN) && FUN %in% c("ecount", "sumweights")) {
        local_scan_k_ecount_them_impl(
          us = graph_us,
          them = graph_them,
          k = k,
          weights_them = edge_weights,
          mode = mode
        )

        ## General
      } else {
        sapply(V(graph_us), function(x) {
          vei <- neighborhood(
            graph_us,
            order = k,
            vertices = x,
            mode = mode
          )[[1]]
          if (!is.function(FUN)) {
            FUN <- getFunction(FUN, where = environment())
          }
          FUN(induced_subgraph(graph_them, vei), ...)
        })
      }
    }
  }

  res <- as.numeric(res)

  if (igraph_opt("add.vertex.names") && is_named(graph_us)) {
    names(res) <- V(graph_us)$name
  }

  res
}


#' Scan statistics on a time series of graphs
#'
#' Calculate scan statistics on a time series of graphs.
#' This is done by calculating the local scan statistics for
#' each graph and each vertex, and then normalizing across the
#' vertices and across the time steps.
#'
#' @param graphs A list of igraph graph objects. They must be all directed
#'   or all undirected and they must have the same number of vertices.
#' @param tau The number of previous time steps to consider for the
#'   time-dependent normalization for individual vertices.  In other words,
#'   the current locality statistics of each vertex will be compared to this
#'   many previous time steps of the same vertex to decide whether it is
#'   significantly larger.
#' @param ell The number of previous time steps to consider
#'   for the aggregated scan statistics. This is essentially a smoothing
#'   parameter.
#' @param locality Whether to calculate the \sQuote{us} or \sQuote{them}
#'   statistics.
#' @param ... Extra arguments are passed to [local_scan()].
#' @return A list with entries:
#'   \describe{
#'     \item{stat}{
#'       The scan statistics in each time step.
#'       It is `NA` for the initial `tau + ell` time steps.
#'     }
#'     \item{arg_max_v}{
#'       The (numeric) vertex IDs for the vertex with the largest locality statistics, at each time step.
#'       It is `NA` for the initial `tau + ell` time steps.
#'     }
#'   }
#'
#' @family scan statistics
#' @export
#' @examples
#' ## Generate a bunch of SBMs, with the last one being different
#' num_t <- 20
#' block_sizes <- c(10, 5, 5)
#' p_ij <- list(p = 0.1, h = 0.9, q = 0.9)
#'
#' P0 <- matrix(p_ij$p, 3, 3)
#' P0[2, 2] <- p_ij$h
#' PA <- P0
#' PA[3, 3] <- p_ij$q
#' num_v <- sum(block_sizes)
#'
#' tsg <- replicate(num_t - 1, P0, simplify = FALSE) %>%
#'   append(list(PA)) %>%
#'   lapply(sample_sbm, n = num_v, block_sizes = block_sizes, directed = TRUE)
#'
#' scan_stat(graphs = tsg, k = 1, tau = 4, ell = 2)
#' scan_stat(graphs = tsg, locality = "them", k = 1, tau = 4, ell = 2)
scan_stat <- function(
  graphs,
  tau = 1,
  ell = 0,
  locality = c("us", "them"),
  ...
) {
  ## List of igraph graphs, all have same directedness and
  ## weightedness
  stopifnot(
    is.list(graphs),
    length(graphs) > 0,
    all(sapply(graphs, is_igraph)),
    length(unique(sapply(graphs, is_directed))) == 1,
    length(unique(sapply(graphs, gorder))) == 1
  )

  ## tau must the a non-negative integer
  stopifnot(length(tau) == 1, tau >= 0, trunc(tau) == tau)

  ## ell must the a non-negative integer
  stopifnot(length(ell) == 1, ell >= 0, trunc(ell) == ell)

  locality <- igraph_match_arg(locality)

  ## number of time steps and number of vertices
  maxTime <- length(graphs)
  nVertex <- vcount(graphs[[1]])

  if (locality == "us") {
    ## Underlying locality stat is us
    lstatPsi <- matrix(0, nrow = nVertex, ncol = maxTime)
    for (i in 1:maxTime) {
      ## locality statistics \Psi over all vertices at t=i
      lstatPsi[, i] <- local_scan(graphs[[i]], ...)
    }
    lstat <- lstatPsi
  } else if (locality == "them") {
    ## Underlying locality stat is \Phi

    lstatPhi <- array(0, dim = c(nVertex, (tau + 1), maxTime))
    for (i in 1:maxTime) {
      if (i > tau) {
        ## graph to trace k-th order neighborhood
        g <- graphs[[i]]
        for (j in 0:tau) {
          ## locality statistics \Phi over all vertices with t=i and t'=i-tau+j
          lstatPhi[, (j + 1), i] <- local_scan(
            graph_us = graphs[[i]],
            graph_them = graphs[[i - tau + j]],
            ...
          )
        }
      }
    }
    lstat <- lstatPhi
  }

  ## vertex-dependent and temporal normalization
  scan_temp_norm(
    scan_vertex_norm(lstat, tau),
    tau,
    ell
  )
}

#' @importFrom stats sd
scan_vertex_norm <- function(input_stat, tau) {
  if (is.matrix(input_stat)) {
    n <- nrow(input_stat)
    nbins <- ncol(input_stat)
    nstat <- matrix(0, n, nbins)
    for (i in 1:nbins) {
      if (i > tau) {
        if (tau == 0) {
          nstat[, i] <- input_stat[, i]
        } else {
          muv <- rowMeans(as.matrix(input_stat[, (i - tau):(i - 1)]))
          sdv <- apply(as.matrix(input_stat[, (i - tau):(i - 1)]), 1, sd)
          sdv[is.na(sdv)] <- 1
          nstat[, i] <- (input_stat[, i] - muv) / pmax(sdv, 1)
        }
      }
    }
  } else {
    dd <- dim(input_stat)
    n <- dd[1]
    nbins <- dd[3]
    nstat <- matrix(0, n, nbins)
    for (i in 1:nbins) {
      if (i > tau) {
        if (tau == 0) {
          nstat[, i] <- input_stat[, (tau + 1), i]
        } else {
          muv <- rowMeans(as.matrix(input_stat[, (1:tau), i]))
          sdv <- apply(as.matrix(input_stat[, (1:tau), i]), 1, sd)
          sdv[is.na(sdv)] <- 1
          nstat[, i] <- (input_stat[, (tau + 1), i] - muv) / pmax(sdv, 1)
        }
      }
    }
  }
  return(nstat)
}

#' @importFrom stats sd
scan_temp_norm <- function(stat, tau, ell) {
  maxTime <- ncol(stat)
  Mtilde <- apply(stat, 2, max)
  argmaxV <- apply(stat, 2, which.max)

  if (ell == 0) {
    res <- list(stat = Mtilde, arg_max_v = argmaxV)
  } else if (ell == 1) {
    res <- list(stat = Mtilde - c(NA, Mtilde[-maxTime]), arg_max_v = argmaxV)
  } else {
    muMtilde <- rep(0, maxTime)
    sdMtilde <- rep(1, maxTime)
    for (i in (ell + 1):maxTime) {
      muMtilde[i] <- mean(Mtilde[(i - ell):(i - 1)])
      sdMtilde[i] <- sd(Mtilde[(i - ell):(i - 1)])
    }
    sstat <- (Mtilde - muMtilde) / pmax(sdMtilde, 1)
    res <- list(stat = sstat, arg_max_v = argmaxV)
  }

  res$stat[seq_len(tau + ell)] <- NA
  res$arg_max_v[seq_len(tau + ell)] <- NA
  res
}
