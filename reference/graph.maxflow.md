# Maximum flow in a graph

**\[deprecated\]**

`graph.maxflow()` was renamed to
[`max_flow()`](https://r.igraph.org/reference/max_flow.md) to create a
more consistent API.

## Usage

``` r
graph.maxflow(graph, source, target, capacity = NULL)
```

## Arguments

- graph:

  The input graph.

- source:

  The ID of the source vertex.

- target:

  The ID of the target vertex (sometimes also called sink).

- capacity:

  Vector giving the capacity of the edges. If this is `NULL` (the
  default) then the `capacity` edge attribute is used. Note that the
  `weight` edge attribute is not used by this function. Capacities must
  not be negative or `NaN`; a vector of only `NA` values means unit
  capacities.

## Related documentation in the C library

[`maxflow()`](https://igraph.org/c/html/1.0.1/igraph-Flows.html#igraph_maxflow),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed)
