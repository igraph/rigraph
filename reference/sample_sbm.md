# Sample stochastic block model

Sampling from the stochastic block model of networks

## Usage

``` r
sample_sbm(
  n = NULL,
  pref_matrix,
  block_sizes,
  ...,
  directed = FALSE,
  loops = FALSE,
  pref.matrix = deprecated(),
  block.sizes = deprecated()
)

sbm(
  n = NULL,
  pref_matrix,
  block_sizes,
  ...,
  directed = FALSE,
  loops = FALSE,
  pref.matrix = deprecated(),
  block.sizes = deprecated()
)
```

## Arguments

- n:

  Number of vertices in the graph. `NULL`, the default, means the sum of
  `block_sizes`; otherwise it must equal that sum.

- pref_matrix:

  The matrix giving the Bernoulli rates. This is a \\K\times K\\ matrix,
  where \\K\\ is the number of groups. The probability of creating an
  edge between vertices from groups \\i\\ and \\j\\ is given by element
  \\(i,j)\\. For undirected graphs, this matrix must be symmetric.

- block_sizes:

  Numeric vector giving the number of vertices in each group. Its sum is
  the number of vertices.

- ...:

  These dots are for future extensions and must be empty.

- directed:

  Logical, whether to create a directed graph.

- loops:

  Logical, whether self-loops are allowed in the graph.

- pref.matrix:

  **\[deprecated\]** Use `pref_matrix` instead.

- block.sizes:

  **\[deprecated\]** Use `block_sizes` instead.

## Value

An igraph graph.

## Details

This function samples graphs from a stochastic block model by (doing the
equivalent of) Bernoulli trials for each potential edge with the
probabilities given by the Bernoulli rate matrix, `pref_matrix`. The
order of the vertices in the generated graph corresponds to the
`block_sizes` argument.

## Related documentation in the C library

[`sbm_game()`](https://igraph.org/c/html/1.0.1/igraph-Games.html#igraph_sbm_game)

## References

Faust, K., & Wasserman, S. (1992a). Blockmodels: Interpretation and
evaluation. *Social Networks*, 14, 5–61.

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
[`sample_smallworld()`](https://r.igraph.org/reference/sample_smallworld.md),
[`sample_traits_callaway()`](https://r.igraph.org/reference/sample_traits_callaway.md),
[`sample_tree()`](https://r.igraph.org/reference/sample_tree.md)

## Author

Gabor Csardi <csardi.gabor@gmail.com>

## Examples

``` r

## Two groups with not only few connection between groups
pm <- cbind(c(0.1, 0.001), c(0.001, 0.05))
g <- sample_sbm(pref_matrix = pm, block_sizes = c(300, 700))
g
#> ── <igraph> Stochastic block model ────────────────────────────────── afb950b ──
#> ℹ undirected
#> ℹ 1000 vertices · 17053 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → graph:  name <chr>, loops <lgl>
#> 
#> ── Edges ───────────────────────────────────────────────────────────────────────
#>     [1] 1 ─ 2       3 ─ 4       1 ─ 9       2 ─ 9       10 ─ 11     8 ─ 12     
#>     [7] 5 ─ 15      1 ─ 16      13 ─ 16     12 ─ 17     1 ─ 18      1 ─ 19     
#>    [13] 3 ─ 19      6 ─ 19      15 ─ 19     17 ─ 20     19 ─ 20     7 ─ 21     
#>    [19] 19 ─ 21     2 ─ 22      12 ─ 22     14 ─ 22     16 ─ 22     12 ─ 24    
#>    [25] 13 ─ 24     11 ─ 25     23 ─ 25     8 ─ 26      11 ─ 26     13 ─ 26    
#>    [31] 19 ─ 26     15 ─ 27     1 ─ 28      7 ─ 28      11 ─ 28     13 ─ 28    
#>    [37] 17 ─ 28     23 ─ 28     27 ─ 28     2 ─ 30      9 ─ 30      13 ─ 30    
#>    [43] 24 ─ 30     25 ─ 30     27 ─ 30     6 ─ 31      9 ─ 31      10 ─ 31    
#>    [49] 12 ─ 31     29 ─ 31     30 ─ 31     2 ─ 35      6 ─ 35      21 ─ 35    
#>    [55] 10 ─ 36     18 ─ 36     26 ─ 36     32 ─ 36     1 ─ 37      17 ─ 37    
#> + ... omitted several edges
```
