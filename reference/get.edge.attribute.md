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
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)
