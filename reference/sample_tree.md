# Sample trees randomly and uniformly

`sample_tree()` generates a random with a given number of nodes uniform
at random from the set of labelled trees.

## Usage

``` r
sample_tree(n, ..., directed = FALSE, algorithm = c("lerw", "prufer"))
```

## Arguments

- n:

  The number of nodes in the tree

- ...:

  These dots are for future extensions and must be empty.

- directed:

  Whether to create a directed tree. The edges of the tree are oriented
  away from the root.

- algorithm:

  The algorithm to use to generate the tree. ‘prufer’ samples Prüfer
  sequences uniformly and then converts the sampled sequence to a tree.
  ‘lerw’ performs a loop-erased random walk on the complete graph to
  uniformly sampleits spanning trees. (This is also known as Wilson's
  algorithm). The default is ‘lerw’. Note that the method based on
  Prüfer sequences does not support directed trees at the moment.

## Value

A graph object.

## Details

In other words, the function generates each possible labelled tree with
the given number of nodes with the same probability.

## Related documentation in the C library

[`tree_game()`](https://igraph.org/c/html/0.10.17/igraph-Generators.html#igraph_tree_game)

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
[`sample_growing()`](https://r.igraph.org/reference/sample_growing.md),
[`sample_hierarchical_sbm()`](https://r.igraph.org/reference/sample_hierarchical_sbm.md),
[`sample_islands()`](https://r.igraph.org/reference/sample_islands.md),
[`sample_k_regular()`](https://r.igraph.org/reference/sample_k_regular.md),
[`sample_last_cit()`](https://r.igraph.org/reference/sample_last_cit.md),
[`sample_pa()`](https://r.igraph.org/reference/sample_pa.md),
[`sample_pa_age()`](https://r.igraph.org/reference/sample_pa_age.md),
[`sample_pref()`](https://r.igraph.org/reference/sample_pref.md),
[`sample_sbm()`](https://r.igraph.org/reference/sample_sbm.md),
[`sample_smallworld()`](https://r.igraph.org/reference/sample_smallworld.md),
[`sample_traits_callaway()`](https://r.igraph.org/reference/sample_traits_callaway.md)

## Examples

``` r

g <- sample_tree(100, algorithm = "lerw")
```
