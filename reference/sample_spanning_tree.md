# Samples from the spanning trees of a graph randomly and uniformly

`sample_spanning_tree()` picks a spanning tree of an undirected graph
randomly and uniformly, using loop-erased random walks.

## Usage

``` r
sample_spanning_tree(graph, ..., vertex = NULL)
```

## Arguments

- graph:

  The input graph to sample from. Edge directions are ignored if the
  graph is directed.

- ...:

  These dots are for future extensions and must be empty.

- vertex:

  When the graph is disconnected, this argument specifies how to handle
  the situation. When `NULL` (the default), the sampling will be
  performed component-wise, and the result will be a spanning forest.
  When the argument contains a single vertex, only the component
  containing the given vertex will be processed, and the result will be
  a spanning tree of the component of the graph. Before igraph 3.0.0,
  `0` meant "no vertex"; it is still accepted, with a deprecation
  warning.

## Value

An edge sequence containing the edges of the spanning tree. Use
[`subgraph_from_edges()`](https://r.igraph.org/reference/subgraph.md) to
extract the corresponding subgraph.

## Related documentation in the C library

[`random_spanning_tree()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_random_spanning_tree),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount)

## See also

[`subgraph_from_edges()`](https://r.igraph.org/reference/subgraph.md) to
extract the tree itself

Other trees:
[`is_forest()`](https://r.igraph.org/reference/is_forest.md),
[`is_tree()`](https://r.igraph.org/reference/is_tree.md),
[`make_from_prufer()`](https://r.igraph.org/reference/make_from_prufer.md),
[`to_prufer()`](https://r.igraph.org/reference/to_prufer.md)

## Examples

``` r

g <- make_full_graph(10) %du% make_full_graph(5)
edges <- sample_spanning_tree(g)
forest <- subgraph_from_edges(g, edges)
```
