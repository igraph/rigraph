# Find Bonacich Power Centrality Scores of Network Positions

**\[deprecated\]**

`bonpow()` was renamed to
[`power_centrality()`](https://r.igraph.org/reference/power_centrality.md)
to create a more consistent API.

## Usage

``` r
bonpow(
  graph,
  nodes = V(graph),
  loops = FALSE,
  exponent = 1,
  rescale = FALSE,
  tol = 1e-07,
  sparse = TRUE
)
```

## Arguments

- graph:

  the input graph.

- nodes:

  **\[deprecated\]** Use `vertices` instead.

- loops:

  Logical indicating whether or not the diagonal should be treated as
  valid data. Set this true if and only if the data can contain loops.
  `loops` is `FALSE` by default. With `TRUE`, a loop of an undirected
  graph counts twice on the diagonal, as in
  [`as_adjacency_matrix()`](https://r.igraph.org/reference/as_adjacency_matrix.md).

- exponent:

  exponent (decay rate) for the Bonacich power centrality score; can be
  negative

- rescale:

  **\[deprecated\]** Use `normalized` in
  [`power_centrality()`](https://r.igraph.org/reference/power_centrality.md)
  instead.

- tol:

  tolerance for near-singularities during matrix inversion (see
  [`Matrix::solve()`](https://rdrr.io/pkg/Matrix/man/solve-methods.html))

- sparse:

  Logical, whether to use sparse matrices for the calculation. The
  ‘Matrix’ package is required for sparse matrix support

## Related documentation in the C library

[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_adjacency()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_adjacency),
[`get_adjacency_sparse()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_adjacency_sparse),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`has_loop()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_loop),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)
