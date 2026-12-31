# Diameter of a graph

**\[deprecated\]**

`farthest.nodes()` was renamed to
[`farthest_vertices()`](https://r.igraph.org/reference/diameter.md) to
create a more consistent API.

## Usage

``` r
farthest.nodes(graph, directed = TRUE, unconnected = TRUE, weights = NULL)
```

## Arguments

- graph:

  The graph to analyze.

- directed:

  Logical, whether directed or undirected paths are to be considered.
  This is ignored for undirected graphs.

- unconnected:

  Logical, what to do if the graph is unconnected. If FALSE, the
  diameter is `Inf`, and
  [`get_diameter()`](https://r.igraph.org/reference/diameter.md) and
  [`farthest_vertices()`](https://r.igraph.org/reference/diameter.md)
  return no vertices. If TRUE, the diameters of the connected components
  will be calculated and the largest one will be returned.

- weights:

  Optional positive weight vector for calculating weighted distances. If
  the graph has a `weight` edge attribute, then this is used by default.
  Set this to `NA` to ignore the `weight` edge attribute.

## Related documentation in the C library

[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)
