# Convert graphNEL objects from the graph package to igraph

**\[deprecated\]**

`igraph.from.graphNEL()` was renamed to
[`graph_from_graphnel()`](https://r.igraph.org/reference/graph_from_graphnel.md)
to create a more consistent API.

## Usage

``` r
igraph.from.graphNEL(graphNEL, name = TRUE, weight = TRUE, unlist.attrs = TRUE)
```

## Arguments

- graphNEL:

  The graphNEL graph.

- name:

  Logical, whether to add graphNEL vertex names as an igraph vertex
  attribute called ‘`name`’.

- weight:

  Logical, whether to add graphNEL edge weights as an igraph edge
  attribute called ‘`weight`’. (graphNEL graphs are always weighted.)

## Related documentation in the C library

[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`adjlist()`](https://igraph.org/c/html/1.0.1/igraph-Generators.html#igraph_adjlist),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)
