# Create graphs from adjacency matrices

**\[deprecated\]**

`graph.adjacency()` was renamed to
[`graph_from_adjacency_matrix()`](https://r.igraph.org/reference/graph_from_adjacency_matrix.md)
to create a more consistent API.

## Usage

``` r
graph.adjacency(
  adjmatrix,
  mode = c("directed", "undirected", "max", "min", "upper", "lower", "plus"),
  weighted = NULL,
  diag = TRUE,
  add.colnames = NULL,
  add.rownames = NA
)
```

## Arguments

- adjmatrix:

  A square adjacency matrix. From igraph version 0.5.1 this can be a
  sparse matrix created with the `Matrix` package.

- mode:

  Character scalar, specifies how igraph should interpret the supplied
  matrix. See also the `weighted` argument, the interpretation depends
  on that too. Possible values are: `directed`, `undirected`, `upper`,
  `lower`, `max`, `min`, `plus`. See details below.

- weighted:

  This argument specifies whether to create a weighted graph from an
  adjacency matrix. If it is `NULL` then an unweighted graph is created
  and the elements of the adjacency matrix gives the number of edges
  between the vertices. If it is a character constant then for every
  non-zero matrix entry an edge is created and the value of the entry is
  added as an edge attribute named by the `weighted` argument. If it is
  `TRUE` then a weighted graph is created and the name of the edge
  attribute will be `weight`. See also details below.

- diag:

  **\[superseded\]** Use `loops` instead. `TRUE` is `loops = "once"`,
  `FALSE` is `loops = "none"`. `diag` still works without a warning, so
  that code which must also run with igraph versions before 3.0.0, where
  `loops` does not exist, can pass `diag = TRUE` to keep reading the
  diagonal as the number of loops.

## Related documentation in the C library

[`adjacency()`](https://igraph.org/c/html/1.0.1/igraph-Generators.html#igraph_adjacency),
[`weighted_adjacency()`](https://igraph.org/c/html/1.0.1/igraph-Generators.html#igraph_weighted_adjacency),
[`sparse_adjacency()`](https://igraph.org/c/html/1.0.1/igraph-Generators.html#igraph_sparse_adjacency),
[`sparse_weighted_adjacency()`](https://igraph.org/c/html/1.0.1/igraph-Generators.html#igraph_sparse_weighted_adjacency),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)
