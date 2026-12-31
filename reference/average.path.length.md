# Shortest (directed or undirected) paths between vertices

**\[deprecated\]**

`average.path.length()` was renamed to
[`mean_distance()`](https://r.igraph.org/reference/distances.md) to
create a more consistent API.

## Usage

``` r
average.path.length(
  graph,
  weights = NULL,
  directed = TRUE,
  unconnected = TRUE,
  details = FALSE
)
```

## Arguments

- graph:

  The graph to work on.

- weights:

  Possibly a numeric vector giving edge weights. If this is `NULL` and
  the graph has a `weight` edge attribute, then the attribute is used.
  If this is `NA` then no weights are used (even if the graph has a
  `weight` attribute). In a weighted graph, the length of a path is the
  sum of the weights of its constituent edges. See
  [`is_weighted()`](https://r.igraph.org/reference/is_weighted.md) for
  how igraph functions use `weights`.

- directed:

  Whether to consider directed paths in directed graphs, this argument
  is ignored for undirected graphs.

- unconnected:

  What to do if the graph is unconnected (not strongly connected if
  directed paths are considered). If TRUE, only the lengths of the
  existing paths are considered and averaged; if FALSE, the length of
  the missing paths are considered as having infinite length, making the
  mean distance infinite as well.

- details:

  Whether to provide additional details in the result. Functions
  accepting this argument (like
  [`mean_distance()`](https://r.igraph.org/reference/distances.md))
  return additional information like the number of disconnected vertex
  pairs in the result when this parameter is set to `TRUE`.

## Related documentation in the C library

[`average_path_length()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_average_path_length),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)
