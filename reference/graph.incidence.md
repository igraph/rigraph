# Create graphs from a bipartite adjacency matrix

**\[deprecated\]**

`graph.incidence()` was renamed to
[`graph_from_biadjacency_matrix()`](https://r.igraph.org/reference/graph_from_biadjacency_matrix.md)
to create a more consistent API.

## Usage

``` r
graph.incidence(
  incidence,
  directed = FALSE,
  mode = c("all", "out", "in", "total"),
  multiple = FALSE,
  weighted = NULL,
  add.names = NULL
)
```

## Arguments

- incidence:

  The input bipartite adjacency matrix. It can also be a sparse matrix
  from the `Matrix` package.

- directed:

  Logical, whether to create a directed graph.

- mode:

  A character constant, defines the direction of the edges in directed
  graphs, ignored for undirected graphs. If ‘`out`’, then edges go from
  vertices of the first kind (corresponding to rows in the bipartite
  adjacency matrix) to vertices of the second kind (columns in the
  incidence matrix). If ‘`in`’, then the opposite direction is used. If
  ‘`all`’ or ‘`total`’, then mutual edges are created.

- multiple:

  Logical, specifies how to interpret the matrix elements. See details
  below.

- weighted:

  This argument specifies whether to create a weighted graph from the
  bipartite adjacency matrix. If it is `NULL` then an unweighted graph
  is created and the `multiple` argument is used to determine the edges
  of the graph. If it is a character constant then for every non-zero
  matrix entry an edge is created and the value of the entry is added as
  an edge attribute named by the `weighted` argument. If it is `TRUE`
  then a weighted graph is created and the name of the edge attribute
  will be ‘`weight`’.

## Related documentation in the C library

[`biadjacency()`](https://igraph.org/c/html/1.0.1/igraph-Bipartite.html#igraph_biadjacency),
[`add_edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_add_edges),
[`create()`](https://igraph.org/c/html/1.0.1/igraph-Generators.html#igraph_create),
[`empty()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_empty),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`famous()`](https://igraph.org/c/html/1.0.1/igraph-Generators.html#igraph_famous),
[`simplify()`](https://igraph.org/c/html/1.0.1/igraph-Operators.html#igraph_simplify),
[`is_simple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_is_simple),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)
