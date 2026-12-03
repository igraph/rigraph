# Generate random graphs using preferential attachment

**\[deprecated\]**

`barabasi.game()` was renamed to
[`sample_pa()`](https://r.igraph.org/reference/sample_pa.md) to create a
more consistent API.

## Usage

``` r
barabasi.game(
  n,
  power = 1,
  m = NULL,
  out.dist = NULL,
  out.seq = NULL,
  out.pref = FALSE,
  zero.appeal = 1,
  directed = TRUE,
  algorithm = c("psumtree", "psumtree-multiple", "bag"),
  start.graph = NULL
)
```

## Arguments

- n:

  Number of vertices.

- power:

  The power of the preferential attachment, the default is one, i.e.
  linear preferential attachment.

- m:

  Numeric constant, the number of edges to add in each time step,
  defaults to 1. This argument is only used if both `out_dist` and
  `out_seq` are omitted or NULL.

- directed:

  Whether to create a directed graph.

- algorithm:

  The algorithm to use for the graph generation. `psumtree` uses a
  partial prefix-sum tree to generate the graph, this algorithm can
  handle any `power` and `zero_appeal` values and never generates
  multiple edges. `psumtree-multiple` also uses a partial prefix-sum
  tree, but the generation of multiple edges is allowed. Before the 0.6
  version igraph used this algorithm if `power` was not one, or
  `zero_appeal` was not one. `bag` is the algorithm that was previously
  (before version 0.6) used if `power` was one and `zero_appeal` was one
  as well. It works by putting the IDs of the vertices into a bag
  (multiset, really), exactly as many times as their (in-)degree, plus
  once more. Then the required number of cited vertices are drawn from
  the bag, with replacement. This method might generate multiple edges.
  It only works if `power` and `zero_appeal` are equal one.

## Related documentation in the C library

[`barabasi_game()`](https://igraph.org/c/html/0.10.17/igraph-Generators.html#igraph_barabasi_game),
[`vcount()`](https://igraph.org/c/html/0.10.17/igraph-Basic.html#igraph_vcount)
