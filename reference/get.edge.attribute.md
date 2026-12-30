# Query edge attributes of a graph

**\[deprecated\]**

`get.edge.attribute()` was renamed to
[`edge_attr()`](https://r.igraph.org/reference/edge_attr.md) to create a
more consistent API.

## Usage

``` r
get.edge.attribute(graph, name, index = E(graph))
```

## Arguments

- graph:

  The graph

- name:

  The name of the attribute to query. If missing, then all edge
  attributes are returned in a list.

- index:

  **\[deprecated\]** Use `edges` instead.

## Related documentation in the C library

[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed)
