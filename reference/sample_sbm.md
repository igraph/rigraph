# Sample stochastic block model

Sampling from the stochastic block model of networks

## Usage

``` r
sample_sbm(
  n,
  pref_matrix,
  block_sizes,
  ...,
  directed = FALSE,
  loops = FALSE,
  pref.matrix = deprecated(),
  block.sizes = deprecated()
)

sbm(
  n,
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

  Number of vertices in the graph.

- pref_matrix:

  The matrix giving the Bernoulli rates. This is a \\K\times K\\ matrix,
  where \\K\\ is the number of groups. The probability of creating an
  edge between vertices from groups \\i\\ and \\j\\ is given by element
  \\(i,j)\\. For undirected graphs, this matrix must be symmetric.

- block_sizes:

  Numeric vector giving the number of vertices in each group. The sum of
  the vector must match the number of vertices.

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
g <- sample_sbm(1000, pref_matrix = pm, block_sizes = c(300, 700))
g
#> ── <igraph> Stochastic block model ────────────────────────────────── bfaf83e ──
#> ℹ undirected
#> ℹ 1000 vertices · 16764 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → graph:  name <chr>, loops <lgl>
#> 
#> ── Edges ───────────────────────────────────────────────────────────────────────
#>     [1] 2 ─ 3       1 ─ 4       6 ─ 7       2 ─ 8       1 ─ 10      2 ─ 11     
#>     [7] 3 ─ 11      6 ─ 12      3 ─ 13      10 ─ 13     11 ─ 13     1 ─ 14     
#>    [13] 3 ─ 14      6 ─ 16      2 ─ 17      6 ─ 17      9 ─ 17      16 ─ 18    
#>    [19] 11 ─ 19     12 ─ 19     13 ─ 19     16 ─ 20     4 ─ 21      19 ─ 21    
#>    [25] 1 ─ 22      2 ─ 22      8 ─ 22      11 ─ 22     17 ─ 22     1 ─ 23     
#>    [31] 14 ─ 23     5 ─ 24      7 ─ 24      9 ─ 24      19 ─ 24     4 ─ 25     
#>    [37] 10 ─ 25     13 ─ 25     14 ─ 25     1 ─ 26      7 ─ 26      5 ─ 27     
#>    [43] 8 ─ 27      23 ─ 27     23 ─ 28     8 ─ 29      9 ─ 29      21 ─ 29    
#>    [49] 22 ─ 29     25 ─ 29     9 ─ 30      11 ─ 30     17 ─ 30     22 ─ 30    
#>    [55] 25 ─ 30     28 ─ 31     1 ─ 32      9 ─ 32      10 ─ 32     17 ─ 32    
#> + ... omitted several edges
```
