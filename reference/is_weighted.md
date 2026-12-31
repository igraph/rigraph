# Weighted graphs

In weighted graphs, a real number is assigned to each (directed or
undirected) edge.

## Usage

``` r
is_weighted(graph)
```

## Arguments

- graph:

  The input graph.

## Value

A logical scalar.

## Details

In igraph edge weights are represented via an edge attribute, called
‘weight’. The `is_weighted()` function only checks that such an
attribute exists. (It does not even checks that it is a numeric edge
attribute.)

Edge weights are used for different purposes by the different functions.
E.g. shortest path functions use it as the cost of the path; community
finding methods use it as the strength of the relationship between two
vertices, etc. Check the manual pages of the functions working with
weighted graphs for details.

## The `weights` argument

Most functions that can use edge weights have a `weights` argument,
which accepts one of the following:

- a numeric vector with one weight for each edge, in the order of the
  edge IDs, which is used even if the graph has a `weight` edge
  attribute;

- `NULL`, usually the default: the `weight` edge attribute is used if
  the graph has one, otherwise the edges are unweighted;

- `NA`: no weights are used, even if the graph has a `weight` edge
  attribute.

So to run a function without weights on a weighted graph, pass
`weights = NA` instead of deleting the attribute.

A few functions deviate from this convention:

- [`edge_density()`](https://r.igraph.org/reference/edge_density.md) and
  [`subgraph_centrality()`](https://r.igraph.org/reference/subgraph_centrality.md)
  default to `weights = NA`, so they ignore the `weight` edge attribute
  unless `weights = NULL` is given.

- [`local_scan()`](https://r.igraph.org/reference/local_scan.md) uses
  weights only with `weighted = TRUE`.

- [`diversity()`](https://r.igraph.org/reference/diversity.md),
  [`graphlet_basis()`](https://r.igraph.org/reference/graphlet_basis.md),
  [`graphlet_proj()`](https://r.igraph.org/reference/graphlet_basis.md)
  and [`graphlets()`](https://r.igraph.org/reference/graphlet_basis.md)
  require weights, so `weights = NA` is an error.

- [`feedback_vertex_set()`](https://r.igraph.org/reference/feedback_vertex_set.md)
  takes vertex weights, and uses the `weight` vertex attribute by
  default.

- [`as_adjacency_matrix()`](https://r.igraph.org/reference/as_adjacency_matrix.md),
  [`as_biadjacency_matrix()`](https://r.igraph.org/reference/as_biadjacency_matrix.md),
  [`alpha_centrality()`](https://r.igraph.org/reference/alpha_centrality.md)
  and
  [`power_centrality()`](https://r.igraph.org/reference/power_centrality.md)
  also accept the name of an edge attribute.

- [`write_graph()`](https://r.igraph.org/reference/write_graph.md)
  (formats `"ncol"` and `"lgl"`) takes the name of an edge attribute,
  `"weight"` by default, and `NULL` writes no weights;
  [`read_graph()`](https://r.igraph.org/reference/read_graph.md) (same
  formats) takes `"auto"`, `"yes"` or `"no"`.

## Author

Gabor Csardi <csardi.gabor@gmail.com>

## Examples

``` r

g <- make_ring(10)
shortest_paths(g, 8, 2)
#> $vpath
#> $vpath[[1]]
#> ── <vertex sequence> 5/10 · from 29bdf52 ───────────────────────────────────────
#> [1]  8  9 10  1  2
#> 
#> 
#> $epath
#> NULL
#> 
#> $predecessors
#> NULL
#> 
#> $inbound_edges
#> NULL
#> 
E(g)$weight <- seq_len(ecount(g))
is_weighted(g)
#> [1] TRUE
shortest_paths(g, 8, 2)
#> $vpath
#> $vpath[[1]]
#> ── <vertex sequence> 7/10 · from 29bdf52 ───────────────────────────────────────
#> [1] 8 7 6 5 4 3 2
#> 
#> 
#> $epath
#> NULL
#> 
#> $predecessors
#> NULL
#> 
#> $inbound_edges
#> NULL
#> 

# the weight attribute is used by default, NA ignores it
distances(g, 8, 2)
#>      [,1]
#> [1,]   27
distances(g, 8, 2, weights = NA)
#>      [,1]
#> [1,]    4
distances(g, 8, 2, weights = rep(1, ecount(g)))
#>      [,1]
#> [1,]    4
```
