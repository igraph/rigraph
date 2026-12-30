# Growing random graph generation

This function creates a random graph by simulating its stochastic
evolution.

## Usage

``` r
sample_growing(n, m = 1, ..., directed = TRUE, citation = FALSE)

growing(n, m = 1, ..., directed = TRUE, citation = FALSE)
```

## Arguments

- n:

  Numeric constant, number of vertices in the graph.

- m:

  Numeric constant, number of edges added in each time step.

- ...:

  These dots are for future extensions and must be empty.

- directed:

  Logical, whether to create a directed graph.

- citation:

  Logical. If `TRUE` a citation graph is created, i.e. in each time step
  the added edges are originating from the new vertex.

## Value

A new graph object.

## Details

This is discrete time step model, in each time step a new vertex is
added to the graph and `m` new edges are created. If `citation` is
`FALSE`, both endpoints of each edge are chosen uniformly at random from
the vertices present in that time step, including the new one. Otherwise
the edges connect the new vertex to uniformly randomly chosen old
vertices.

The generated graph may contain multi-edges. When `citation` is `FALSE`,
it may also contain self-loops.

## Related documentation in the C library

[`growing_random_game()`](https://igraph.org/c/html/1.0.1/igraph-Games.html#igraph_growing_random_game)

## See also

Random graph models (games):
[`bipartite_gnm()`](https://r.igraph.org/reference/sample_bipartite_gnm.md),
[`erdos.renyi.game()`](https://r.igraph.org/reference/erdos.renyi.game.md),
[`sample_()`](https://r.igraph.org/reference/sample_.md),
[`sample_bipartite()`](https://r.igraph.org/reference/sample_bipartite.md),
[`sample_chung_lu()`](https://r.igraph.org/reference/sample_chung_lu.md),
[`sample_correlated_gnp()`](https://r.igraph.org/reference/sample_correlated_gnp.md),
[`sample_correlated_gnp_pair()`](https://r.igraph.org/reference/sample_correlated_gnp_pair.md),
[`sample_degseq()`](https://r.igraph.org/reference/sample_degseq.md),
[`sample_dot_product()`](https://r.igraph.org/reference/sample_dot_product.md),
[`sample_fitness()`](https://r.igraph.org/reference/sample_fitness.md),
[`sample_fitness_pl()`](https://r.igraph.org/reference/sample_fitness_pl.md),
[`sample_forestfire()`](https://r.igraph.org/reference/sample_forestfire.md),
[`sample_gnm()`](https://r.igraph.org/reference/sample_gnm.md),
[`sample_gnp()`](https://r.igraph.org/reference/sample_gnp.md),
[`sample_grg()`](https://r.igraph.org/reference/sample_grg.md),
[`sample_hierarchical_sbm()`](https://r.igraph.org/reference/sample_hierarchical_sbm.md),
[`sample_islands()`](https://r.igraph.org/reference/sample_islands.md),
[`sample_k_regular()`](https://r.igraph.org/reference/sample_k_regular.md),
[`sample_last_cit()`](https://r.igraph.org/reference/sample_last_cit.md),
[`sample_pa()`](https://r.igraph.org/reference/sample_pa.md),
[`sample_pa_age()`](https://r.igraph.org/reference/sample_pa_age.md),
[`sample_pref()`](https://r.igraph.org/reference/sample_pref.md),
[`sample_sbm()`](https://r.igraph.org/reference/sample_sbm.md),
[`sample_smallworld()`](https://r.igraph.org/reference/sample_smallworld.md),
[`sample_traits_callaway()`](https://r.igraph.org/reference/sample_traits_callaway.md),
[`sample_tree()`](https://r.igraph.org/reference/sample_tree.md)

## Author

Gabor Csardi <csardi.gabor@gmail.com>

## Examples

``` r

g <- sample_growing(500, citation = FALSE, directed = TRUE)
g2 <- sample_growing(500, citation = TRUE, directed = TRUE)
```
