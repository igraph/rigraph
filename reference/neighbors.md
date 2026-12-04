# Neighboring (adjacent) vertices in a graph

A vertex is a neighbor of another one (in other words, the two vertices
are adjacent), if they are incident to the same edge.

## Usage

``` r
neighbors(
  graph,
  vertex,
  ...,
  mode = c("out", "in", "all", "total"),
  v = deprecated()
)
```

## Arguments

- graph:

  The input graph.

- vertex:

  The vertex of which the adjacent vertices are queried.

- ...:

  These dots are for future extensions and must be empty.

- mode:

  Whether to query outgoing (‘out’), incoming (‘in’) edges, or both
  types (‘all’). This is ignored for undirected graphs.

- v:

  **\[deprecated\]** Use `vertex` instead.

## Value

A vertex sequence containing the neighbors of the input vertex.

## Related documentation in the C library

[`neighbors()`](https://igraph.org/c/html/0.10.17/igraph-Basic.html#igraph_neighbors),
[`vcount()`](https://igraph.org/c/html/0.10.17/igraph-Basic.html#igraph_vcount)

## See also

Other structural queries:
[`[.igraph()`](https://r.igraph.org/reference/sub-.igraph.md),
[`[[.igraph()`](https://r.igraph.org/reference/sub-sub-.igraph.md),
[`adjacent_vertices()`](https://r.igraph.org/reference/adjacent_vertices.md),
[`are_adjacent()`](https://r.igraph.org/reference/are_adjacent.md),
[`ends()`](https://r.igraph.org/reference/ends.md),
[`get_edge_ids()`](https://r.igraph.org/reference/get_edge_ids.md),
[`gorder()`](https://r.igraph.org/reference/gorder.md),
[`gsize()`](https://r.igraph.org/reference/gsize.md),
[`head_of()`](https://r.igraph.org/reference/head_of.md),
[`incident()`](https://r.igraph.org/reference/incident.md),
[`incident_edges()`](https://r.igraph.org/reference/incident_edges.md),
[`is_directed()`](https://r.igraph.org/reference/is_directed.md),
[`tail_of()`](https://r.igraph.org/reference/tail_of.md)

## Examples

``` r
g <- make_graph("Zachary")
n1 <- neighbors(g, 1)
n34 <- neighbors(g, 34)
intersection(n1, n34)
#> ── <vertex sequence> 4/34 · from baec6f6 ───────────────────────────────────────
#> [1]  9 14 20 32
```
