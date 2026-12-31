# Graph Laplacian

**\[deprecated\]**

`graph.laplacian()` was renamed to
[`laplacian_matrix()`](https://r.igraph.org/reference/laplacian_matrix.md)
to create a more consistent API.

## Usage

``` r
graph.laplacian(
  graph,
  normalized = FALSE,
  weights = NULL,
  sparse = igraph_opt("sparsematrices")
)
```

## Arguments

- graph:

  The input graph.

- normalized:

  Deprecated, use `normalization` instead.

- weights:

  An optional vector giving edge weights for weighted Laplacian matrix.
  If this is `NULL` and the graph has an edge attribute called `weight`,
  then it will be used automatically. Set this to `NA` if you want the
  unweighted Laplacian on a graph that has a `weight` edge attribute.

- sparse:

  Logical, whether to return the result as a sparse matrix. The `Matrix`
  package is required for sparse matrices.

## Related documentation in the C library

[`get_laplacian()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_laplacian),
[`get_laplacian_sparse()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_laplacian_sparse),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)
