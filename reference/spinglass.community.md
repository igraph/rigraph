# Finding communities in graphs based on statistical meachanics

**\[deprecated\]**

`spinglass.community()` was renamed to
[`cluster_spinglass()`](https://r.igraph.org/reference/cluster_spinglass.md)
to create a more consistent API.

## Usage

``` r
spinglass.community(
  graph,
  weights = NULL,
  vertex = NULL,
  spins = 25,
  parupdate = FALSE,
  start.temp = 1,
  stop.temp = 0.01,
  cool.fact = 0.99,
  update.rule = c("config", "random", "simple"),
  gamma = 1,
  implementation = c("orig", "neg"),
  gamma.minus = 1
)
```

## Arguments

- graph:

  The input graph. It must not have self-loops. For directed graphs,
  edge directions are ignored with the original implementation and when
  `vertex` is given: each directed edge is used as an undirected one, so
  a pair of mutual edges counts as one edge with double weight. The
  ‘neg’ implementation takes directed graphs into account, with the
  directed version of modularity.

- weights:

  The weights of the edges. It must be a numeric vector of finite
  values, `NULL` or `NA`. If it is `NULL` and the input graph has a
  ‘weight’ edge attribute, then that attribute will be used. If `NULL`
  and no such attribute is present, then the edges will have equal
  weights. Set this to `NA` if the graph was a ‘weight’ edge attribute,
  but you don't want to use it for community detection. A larger edge
  weight means a stronger connection for this function. Negative weights
  are only allowed with the ‘neg’ implementation, and not when `vertex`
  is given.

- vertex:

  This parameter can be used to calculate the community of a given
  vertex without calculating all communities. It must be a single
  vertex, given by its ID or name. Note that if this argument is present
  then some other arguments are ignored. The given vertex is always part
  of the returned community.

- spins:

  Integer constant, the number of spins to use. This is the upper limit
  for the number of communities. It must be at least 2. It is not a
  problem to supply a (reasonably) big number here, in which case some
  spin states will be unpopulated, but the running time grows with the
  number of spins. When `vertex` is given, it does not affect the
  result.

- parupdate:

  Logical, whether to update the spins of the vertices in parallel
  (synchronously) or not. This argument is ignored if the second form of
  the function is used (i.e. the ‘`vertex`’ argument is present). It is
  not implemented in the “neg” implementation, where `TRUE` is an error.
  Parallel updating is not recommended: the annealing may stop
  prematurely and return a poor result.

- gamma:

  Real constant, the gamma argument of the algorithm. This specifies the
  balance between the importance of present and non-present edges in a
  community. Roughly, a comunity is a set of vertices having many edges
  inside the community and few edges outside the community. The default
  1.0 value makes existing and non-existing links equally important.
  Smaller values make the existing links, greater values the missing
  links more important. It must be non-negative and finite.

## Related documentation in the C library

[`community_spinglass()`](https://igraph.org/c/html/1.0.1/igraph-Community.html#igraph_community_spinglass),
[`community_spinglass_single()`](https://igraph.org/c/html/1.0.1/igraph-Community.html#igraph_community_spinglass_single),
[`to_undirected()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_to_undirected),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)
