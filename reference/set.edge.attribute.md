# Set edge attributes

**\[deprecated\]**

`set.edge.attribute()` was renamed to
[`set_edge_attr()`](https://r.igraph.org/reference/set_edge_attr.md) to
create a more consistent API.

## Usage

``` r
set.edge.attribute(graph, name, index = E(graph), value)
```

## Arguments

- graph:

  The graph

- name:

  The name of the attribute to set.

- index:

  **\[deprecated\]** Use `edges` instead.

- value:

  The new value of the attribute for all (or `edges`) edges. If `NULL`,
  the input is returned unchanged.

## Related documentation in the C library

[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed)
