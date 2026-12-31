# Bipartite adjacency matrix of a bipartite graph

**\[deprecated\]**

`get.incidence()` was renamed to
[`as_biadjacency_matrix()`](https://r.igraph.org/reference/as_biadjacency_matrix.md)
to create a more consistent API.

## Usage

``` r
get.incidence(graph, types = NULL, attr = NULL, names = TRUE, sparse = FALSE)
```

## Arguments

- graph:

  The input graph. The direction of the edges is ignored in directed
  graphs.

- types:

  An optional vertex type vector to use instead of the `type` vertex
  attribute. You must supply this argument if the graph has no `type`
  vertex attribute.

- attr:

  **\[deprecated\]** Use `weights` instead. A character edge attribute
  name is forwarded to `weights` unchanged; `NULL` becomes
  `weights = NA`, since `attr = NULL` asked for a traditional unweighted
  matrix while `weights = NULL` picks the `weight` attribute up.

- names:

  Logical, if `TRUE` and the vertices in the graph are named (i.e. the
  graph has a vertex attribute called `name`), then vertex names will be
  added to the result as row and column names. Otherwise the IDs of the
  vertices are used as row and column names.

- sparse:

  Logical, if it is `TRUE` then a sparse matrix is created, you will
  need the `Matrix` package for this.

## Related documentation in the C library

[`get_biadjacency()`](https://igraph.org/c/html/1.0.1/igraph-Bipartite.html#igraph_get_biadjacency),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)
