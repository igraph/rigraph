# Centralize a graph according to the eigenvector centrality of vertices

See [`centralize()`](https://r.igraph.org/reference/centralize.md) for a
summary of graph centralization.

## Usage

``` r
centr_eigen(
  graph,
  ...,
  mode = c("all", "out", "in", "total"),
  options = NULL,
  normalized = TRUE,
  directed = deprecated(),
  scale = deprecated()
)
```

## Arguments

- graph:

  The input graph.

- ...:

  These dots are for future extensions and must be empty.

- mode:

  How to treat edge directions in directed graphs, see
  [`eigen_centrality()`](https://r.igraph.org/reference/eigen_centrality.md).
  The default `"all"` will change to `"out"` in a later release.

- options:

  This is passed to
  [`eigen_centrality()`](https://r.igraph.org/reference/eigen_centrality.md),
  the options for the ARPACK eigensolver. `NULL` means
  [`arpack_defaults()`](https://r.igraph.org/reference/arpack.md).

- normalized:

  Logical. Whether to normalize the graph level centrality score by
  dividing by the theoretical maximum.

- directed:

  **\[deprecated\]** Use `mode` instead: `directed = TRUE` is
  `mode = "out"`, `directed = FALSE` is `mode = "all"`.

- scale:

  **\[defunct\]** Passing it is an error. Computing eigenvector
  centralization requires normalized eigenvector centrality scores.

## Value

A named list with the following components:

- vector:

  The node-level centrality scores.

- value:

  The corresponding eigenvalue.

- options:

  ARPACK options, see the return value of
  [`eigen_centrality()`](https://r.igraph.org/reference/eigen_centrality.md)
  for details.

- centralization:

  The graph level centrality index.

- theoretical_max:

  The same as above, the theoretical maximum centralization score for a
  graph with the same number of vertices.

## Related documentation in the C library

[`centralization_eigenvector_centrality()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_centralization_eigenvector_centrality),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed)

## See also

Other centralization related:
[`centr_betw()`](https://r.igraph.org/reference/centr_betw.md),
[`centr_betw_tmax()`](https://r.igraph.org/reference/centr_betw_tmax.md),
[`centr_clo()`](https://r.igraph.org/reference/centr_clo.md),
[`centr_clo_tmax()`](https://r.igraph.org/reference/centr_clo_tmax.md),
[`centr_degree()`](https://r.igraph.org/reference/centr_degree.md),
[`centr_degree_tmax()`](https://r.igraph.org/reference/centr_degree_tmax.md),
[`centr_eigen_tmax()`](https://r.igraph.org/reference/centr_eigen_tmax.md),
[`centralize()`](https://r.igraph.org/reference/centralize.md)

## Examples

``` r
# A BA graph is quite centralized
g <- sample_pa(1000, m = 4, directed = TRUE)
centr_degree(g, mode = "all")$centralization
#> [1] 0.1523145
centr_clo(g, mode = "all")$centralization
#> [1] 0.4128655
centr_betw(g, directed = FALSE)$centralization
#> [1] 0.2245963
centr_eigen(g, mode = "all")$centralization
#> [1] 0.9418167

# The most centralized graph according to eigenvector centrality
g0 <- make_graph(c(2, 1), n = 10, dir = FALSE)
g1 <- make_star(10, mode = "undirected")
centr_eigen(g0)$centralization
#> Warning: Some eigenvector centralities are nearly zero, indicating that the graph may not be (strongly) connected. Eigenvector centrality is not meaningful for disconnected graphs.
#> Source: centrality/eigenvector.c:101
#> [1] 1
centr_eigen(g1)$centralization
#> [1] 0.75
```
