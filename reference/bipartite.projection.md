# Project a bipartite graph

**\[deprecated\]**

`bipartite.projection()` was renamed to
[`bipartite_projection()`](https://r.igraph.org/reference/bipartite_projection.md)
to create a more consistent API.

## Usage

``` r
bipartite.projection(
  graph,
  types = NULL,
  multiplicity = TRUE,
  probe1 = NULL,
  which = c("both", "true", "false"),
  remove.type = TRUE
)
```

## Arguments

- graph:

  The input graph. It can be directed, but edge directions are ignored
  during the computation.

- types:

  An optional vertex type vector to use instead of the ‘`type`’ vertex
  attribute. You must supply this argument if the graph has no ‘`type`’
  vertex attribute.

- multiplicity:

  If `TRUE`, then igraph keeps the multiplicity of the edges as an edge
  attribute called ‘weight’. E.g. if there is an A-C-B and also an A-D-B
  triple in the bipartite graph (but no more X, such that A-X-B is also
  in the graph), then the multiplicity of the A-B edge in the projection
  will be 2.

- probe1:

  This argument can be used to specify the order of the projections in
  the resulting list. If given, then it is considered as a vertex ID (or
  a symbolic vertex name); the projection containing this vertex will be
  the first one in the result list. This argument is ignored if only one
  projection is requested in argument `which`.

- which:

  A character scalar to specify which projection(s) to calculate. The
  default is to calculate both.

## Related documentation in the C library

[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)
