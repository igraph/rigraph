# Strength or weighted vertex degree

**\[deprecated\]**

`graph.strength()` was renamed to
[`strength()`](https://r.igraph.org/reference/strength.md) to create a
more consistent API.

## Usage

``` r
graph.strength(
  graph,
  vids = V(graph),
  mode = c("all", "out", "in", "total"),
  loops = TRUE,
  weights = NULL
)
```

## Arguments

- graph:

  The input graph.

- vids:

  **\[deprecated\]** Use `vertices` instead.

- mode:

  Character string, “out” for out-degree, “in” for in-degree or “all”
  for the sum of the two. For undirected graphs this argument is
  ignored.

- loops:

  Logical; whether the loop edges are also counted.

- weights:

  Weight vector. If the graph has a `weight` edge attribute, then this
  is used by default. If the graph does not have a `weight` edge
  attribute and this argument is `NULL`, then a
  [`degree()`](https://r.igraph.org/reference/degree.md) is called. If
  this is `NA`, then no edge weights are used (even if the graph has a
  `weight` edge attribute).

## Related documentation in the C library

[`strength()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_strength),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)
