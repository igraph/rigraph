# Community structure detection based on edge betweenness

**\[deprecated\]**

`edge.betweenness.community()` was renamed to
[`cluster_edge_betweenness()`](https://r.igraph.org/reference/cluster_edge_betweenness.md)
to create a more consistent API.

## Usage

``` r
edge.betweenness.community(
  graph,
  weights = NULL,
  directed = TRUE,
  edge.betweenness = TRUE,
  merges = TRUE,
  bridges = TRUE,
  modularity = TRUE,
  membership = TRUE
)
```

## Arguments

- graph:

  The graph to analyze.

- weights:

  The weights of the edges. It must be a positive numeric vector, `NULL`
  or `NA`. If it is `NULL` and the input graph has a ‘weight’ edge
  attribute, then that attribute will be used. If `NULL` and no such
  attribute is present, then the edges will have equal weights. Set this
  to `NA` if the graph was a ‘weight’ edge attribute, but you don't want
  to use it for community detection. Weights are connection strengths:
  the algorithm removes the edge with the highest ratio of betweenness
  to weight first, so that a heavy edge is removed later than a light
  one of similar betweenness, and the modularity is weighted by them.
  Before igraph 3.0.0, weights were path lengths; pass them as `lengths`
  for that.

- directed:

  Logical, whether to calculate directed edge betweenness for directed
  graphs. It is ignored for undirected graphs.

- merges:

  Logical, whether to return the merge matrix representing the
  hierarchical community structure of the network. This argument is
  called `merges`, even if the community structure algorithm itself is
  divisive and not agglomerative: it builds the tree from top to bottom.
  There is one line for each merge (i.e. split) in matrix, the first
  line is the first merge (last split). The communities are identified
  by integer number starting from one. Community IDs smaller than or
  equal to \\N\\, the number of vertices in the graph, belong to
  singleton communities, i.e. individual vertices. Before the first
  merge we have \\N\\ communities numbered from one to \\N\\. The first
  merge, the first line of the matrix creates community \\N+1\\, the
  second merge creates community \\N+2\\, etc.

- bridges:

  Logical, whether to return a list the edge removals which actually
  splitted a component of the graph.

- modularity:

  Logical, whether to calculate the maximum modularity score,
  considering all possibly community structures along the
  edge-betweenness based edge removals.

- membership:

  Logical, whether to calculate the membership vector corresponding to
  the highest possible modularity score.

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
