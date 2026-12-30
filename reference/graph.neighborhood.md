# Neighborhood of graph vertices

**\[deprecated\]**

`graph.neighborhood()` was renamed to
[`make_ego_graph()`](https://r.igraph.org/reference/ego.md) to create a
more consistent API.

## Usage

``` r
graph.neighborhood(
  graph,
  order = 1,
  nodes = V(graph),
  mode = c("all", "out", "in"),
  mindist = 0
)
```

## Arguments

- graph:

  The input graph.

- order:

  Integer giving the order of the neighborhood. Negative values indicate
  an infinite order.

- nodes:

  **\[deprecated\]** Use `vertices` instead.

- mode:

  Character constant, it specifies how to use the direction of the edges
  if a directed graph is analyzed. For ‘out’ only the outgoing edges are
  followed, so all vertices reachable from the source vertex in at most
  `order` steps are counted. For ‘"in"’ all vertices from which the
  source vertex is reachable in at most `order` steps are counted.
  ‘"all"’ ignores the direction of the edges. This argument is ignored
  for undirected graphs.

- mindist:

  The minimum distance to include the vertex in the result.

## Related documentation in the C library

[`neighborhood_graphs()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_neighborhood_graphs),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed)
