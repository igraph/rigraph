# Adjacency lists

Create adjacency lists from a graph, either for adjacent edges or for
neighboring vertices

## Usage

``` r
as_adj_list(
  graph,
  ...,
  mode = c("all", "out", "in", "total"),
  loops = c("twice", "once", "none", "ignore"),
  multiple = TRUE
)

as_adj_edge_list(
  graph,
  ...,
  mode = c("all", "out", "in", "total"),
  loops = c("twice", "once", "none", "ignore")
)
```

## Arguments

- graph:

  The input graph.

- ...:

  These dots are for future extensions and must be empty.

- mode:

  Character scalar, it gives what kind of adjacent edges/vertices to
  include in the lists. ‘`out`’ is for outgoing edges/vertices, ‘`in`’
  is for incoming edges/vertices, ‘`all`’ is for both. This argument is
  ignored for undirected graphs.

- loops:

  Character scalar, how to list a loop edge: `"twice"` (the default),
  `"once"`, or `"none"` to omit loops. `"ignore"` is a synonym of
  `"none"`. In a directed graph a loop is listed once with
  `mode = "out"` or `"in"`, and twice with `mode = "all"` unless
  `loops = "once"`, the same as in
  [`neighbors()`](https://r.igraph.org/reference/neighbors.md) and
  [`degree()`](https://r.igraph.org/reference/degree.md).

- multiple:

  Logical, set to `FALSE` to use only one representative of each set of
  parallel edges.

## Value

A list of `igraph.vs` (`as_adj_list()`) or `igraph.es`
(`as_adj_edge_list()`), or a list of numeric vectors, depending on the
value of `igraph_opt("return.vs.es")`, see details for performance
characteristics.

## Details

`as_adj_list()` returns a list of numeric vectors, which include the IDs
of neighbor vertices (according to the `mode` argument) of all vertices.

`as_adj_edge_list()` returns a list of numeric vectors, which include
the IDs of adjacent edges (according to the `mode` argument) of all
vertices.

If `igraph_opt("return.vs.es")` is true (default), the numeric vectors
of the adjacency lists are coerced to `igraph.vs` or `igraph.es`; this
can be an expensive operation on large graphs.

## Related documentation in the C library

[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)

## See also

[`as_edgelist()`](https://r.igraph.org/reference/as_edgelist.md),
[`as_adjacency_matrix()`](https://r.igraph.org/reference/as_adjacency_matrix.md)

Other conversion:
[`as.matrix.igraph()`](https://r.igraph.org/reference/as.matrix.igraph.md),
[`as_adjacency_matrix()`](https://r.igraph.org/reference/as_adjacency_matrix.md),
[`as_biadjacency_matrix()`](https://r.igraph.org/reference/as_biadjacency_matrix.md),
[`as_data_frame()`](https://r.igraph.org/reference/graph_from_data_frame.md),
[`as_directed()`](https://r.igraph.org/reference/as_directed.md),
[`as_edgelist()`](https://r.igraph.org/reference/as_edgelist.md),
[`as_graphnel()`](https://r.igraph.org/reference/as_graphnel.md),
[`as_long_data_frame()`](https://r.igraph.org/reference/as_long_data_frame.md),
[`graph_from_adj_list()`](https://r.igraph.org/reference/graph_from_adj_list.md),
[`graph_from_graphnel()`](https://r.igraph.org/reference/graph_from_graphnel.md)

## Author

Gabor Csardi <csardi.gabor@gmail.com>

## Examples

``` r

g <- make_ring(10)
as_adj_list(g)
#> [[1]]
#> ── <vertex sequence> 2/10 · from c14b461 ───────────────────────────────────────
#> [1]  2 10
#> 
#> [[2]]
#> ── <vertex sequence> 2/10 · from c14b461 ───────────────────────────────────────
#> [1] 1 3
#> 
#> [[3]]
#> ── <vertex sequence> 2/10 · from c14b461 ───────────────────────────────────────
#> [1] 2 4
#> 
#> [[4]]
#> ── <vertex sequence> 2/10 · from c14b461 ───────────────────────────────────────
#> [1] 3 5
#> 
#> [[5]]
#> ── <vertex sequence> 2/10 · from c14b461 ───────────────────────────────────────
#> [1] 4 6
#> 
#> [[6]]
#> ── <vertex sequence> 2/10 · from c14b461 ───────────────────────────────────────
#> [1] 5 7
#> 
#> [[7]]
#> ── <vertex sequence> 2/10 · from c14b461 ───────────────────────────────────────
#> [1] 6 8
#> 
#> [[8]]
#> ── <vertex sequence> 2/10 · from c14b461 ───────────────────────────────────────
#> [1] 7 9
#> 
#> [[9]]
#> ── <vertex sequence> 2/10 · from c14b461 ───────────────────────────────────────
#> [1]  8 10
#> 
#> [[10]]
#> ── <vertex sequence> 2/10 · from c14b461 ───────────────────────────────────────
#> [1] 1 9
#> 
as_adj_edge_list(g)
#> [[1]]
#> ── <edge sequence> 2/10 · from c14b461 ─────────────────────────────────────────
#> [1] 1 ─ 2   1 ─ 10 
#> 
#> [[2]]
#> ── <edge sequence> 2/10 · from c14b461 ─────────────────────────────────────────
#> [1] 1 ─ 2  2 ─ 3 
#> 
#> [[3]]
#> ── <edge sequence> 2/10 · from c14b461 ─────────────────────────────────────────
#> [1] 2 ─ 3  3 ─ 4 
#> 
#> [[4]]
#> ── <edge sequence> 2/10 · from c14b461 ─────────────────────────────────────────
#> [1] 3 ─ 4  4 ─ 5 
#> 
#> [[5]]
#> ── <edge sequence> 2/10 · from c14b461 ─────────────────────────────────────────
#> [1] 4 ─ 5  5 ─ 6 
#> 
#> [[6]]
#> ── <edge sequence> 2/10 · from c14b461 ─────────────────────────────────────────
#> [1] 5 ─ 6  6 ─ 7 
#> 
#> [[7]]
#> ── <edge sequence> 2/10 · from c14b461 ─────────────────────────────────────────
#> [1] 6 ─ 7  7 ─ 8 
#> 
#> [[8]]
#> ── <edge sequence> 2/10 · from c14b461 ─────────────────────────────────────────
#> [1] 7 ─ 8  8 ─ 9 
#> 
#> [[9]]
#> ── <edge sequence> 2/10 · from c14b461 ─────────────────────────────────────────
#> [1] 8 ─ 9   9 ─ 10 
#> 
#> [[10]]
#> ── <edge sequence> 2/10 · from c14b461 ─────────────────────────────────────────
#> [1] 1 ─ 10  9 ─ 10 
#> 
```
