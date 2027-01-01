# Find Eigenvector Centrality Scores of Network Positions

**\[deprecated\]**

`evcent()` was renamed to
[`eigen_centrality()`](https://r.igraph.org/reference/eigen_centrality.md)
to create a more consistent API.

## Usage

``` r
evcent(
  graph,
  directed = FALSE,
  scale = deprecated(),
  weights = NULL,
  options = arpack_defaults()
)
```

## Arguments

- graph:

  Graph to be analyzed.

- directed:

  **\[deprecated\]** Use `mode` instead: `directed = TRUE` is
  `mode = "out"`, `directed = FALSE` is `mode = "all"`.

- scale:

  **\[deprecated\]** Ignored, with a warning: scores are always scaled
  so that the largest one is 1.

- weights:

  A numerical vector or `NULL`. This argument can be used to give edge
  weights for calculating the weighted eigenvector centrality of
  vertices. If this is `NULL` and the graph has a `weight` edge
  attribute then that is used. If `weights` is a numerical vector then
  it is used, even if the graph has a `weight` edge attribute. If this
  is `NA`, then no edge weights are used (even if the graph has a
  `weight` edge attribute). Note that if there are negative edge weights
  and the direction of the edges is considered, then the eigenvector
  might be complex. In this case only the real part is reported. This
  function interprets weights as connection strength. Higher weights
  spread the centrality better.

- options:

  A named list, to override some ARPACK options. See
  [`arpack()`](https://r.igraph.org/reference/arpack.md) for details.
  `NULL` means
  [`arpack_defaults()`](https://r.igraph.org/reference/arpack.md).

## Related documentation in the C library

[`eigenvector_centrality()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_eigenvector_centrality),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)
