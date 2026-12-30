# Theoretical maximum for eigenvector centralization

See [`centralize()`](https://r.igraph.org/reference/centralize.md) for a
summary of graph centralization.

## Usage

``` r
centr_eigen_tmax(
  graph = NULL,
  n = 0,
  ...,
  mode = c("all", "out", "in", "total"),
  directed = deprecated(),
  scale = deprecated(),
  nodes = deprecated()
)
```

## Arguments

- graph:

  The input graph. It can also be `NULL`, if `n` is given.

- n:

  The number of vertices. This is ignored if the graph is given.

- ...:

  These dots are for future extensions and must be empty.

- mode:

  How to treat edge directions in directed graphs, see
  [`eigen_centrality()`](https://r.igraph.org/reference/eigen_centrality.md).
  The default `"all"` will change to `"out"` in a later release.

- directed:

  **\[deprecated\]** Use `mode` instead: `directed = TRUE` is
  `mode = "out"`, `directed = FALSE` is `mode = "all"`.

- scale:

  **\[defunct\]** Passing it is an error. Computing eigenvector
  centralization requires normalized eigenvector centrality scores.

- nodes:

  **\[deprecated\]** Use `n` instead.

## Value

Real scalar, the theoretical maximum (unnormalized) graph eigenvector
centrality score for graphs with given vertex count and other
parameters.

## Related documentation in the C library

[`centralization_eigenvector_centrality_tmax()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_centralization_eigenvector_centrality_tmax),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed)

## See also

Other centralization related:
[`centr_betw()`](https://r.igraph.org/reference/centr_betw.md),
[`centr_betw_tmax()`](https://r.igraph.org/reference/centr_betw_tmax.md),
[`centr_clo()`](https://r.igraph.org/reference/centr_clo.md),
[`centr_clo_tmax()`](https://r.igraph.org/reference/centr_clo_tmax.md),
[`centr_degree()`](https://r.igraph.org/reference/centr_degree.md),
[`centr_degree_tmax()`](https://r.igraph.org/reference/centr_degree_tmax.md),
[`centr_eigen()`](https://r.igraph.org/reference/centr_eigen.md),
[`centralize()`](https://r.igraph.org/reference/centralize.md)

## Examples

``` r
# A BA graph is quite centralized
g <- sample_pa(1000, m = 4, directed = TRUE)
centr_eigen(g, normalized = FALSE, mode = "all")$centralization %>%
  `/`(centr_eigen_tmax(g, mode = "all"))
#> [1] 0.9386488
centr_eigen(g, normalized = TRUE, mode = "all")$centralization
#> [1] 0.9386488
```
