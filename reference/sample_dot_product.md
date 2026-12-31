# Generate random graphs according to the random dot product graph model

In this model, each vertex is represented by a latent position vector.
Probability of an edge between two vertices are given by the dot product
of their latent position vectors.

## Usage

``` r
sample_dot_product(vecs, ..., directed = FALSE)

dot_product(vecs, ..., directed = FALSE)
```

## Arguments

- vecs:

  A numeric matrix in which each latent position vector is a column.

- ...:

  These dots are for future extensions and must be empty.

- directed:

  A Logical, TRUE if the generated graph should be directed.

## Value

An igraph graph object which is the generated random dot product graph.

## Details

The dot product of the latent position vectors should be in the \[0,1\]
interval, otherwise a warning is given. For negative dot products, no
edges are added; dot products that are larger than one always add an
edge.

## Related documentation in the C library

[`dot_product_game()`](https://igraph.org/c/html/1.0.1/igraph-Games.html#igraph_dot_product_game)

## References

Christine Leigh Myers Nickel: Random dot product graphs, a model for
social networks. Dissertation, Johns Hopkins University, Maryland, USA,
2006.

## See also

[`sample_dirichlet()`](https://r.igraph.org/reference/sample_dirichlet.md),
[`sample_sphere_surface()`](https://r.igraph.org/reference/sample_sphere_surface.md)
and
[`sample_sphere_volume()`](https://r.igraph.org/reference/sample_sphere_volume.md)
for sampling position vectors.

Random graph models (games):
[`bipartite_gnm()`](https://r.igraph.org/reference/sample_bipartite_gnm.md),
[`erdos.renyi.game()`](https://r.igraph.org/reference/erdos.renyi.game.md),
[`sample_()`](https://r.igraph.org/reference/sample_.md),
[`sample_bipartite()`](https://r.igraph.org/reference/sample_bipartite.md),
[`sample_chung_lu()`](https://r.igraph.org/reference/sample_chung_lu.md),
[`sample_correlated_gnp()`](https://r.igraph.org/reference/sample_correlated_gnp.md),
[`sample_correlated_gnp_pair()`](https://r.igraph.org/reference/sample_correlated_gnp_pair.md),
[`sample_degseq()`](https://r.igraph.org/reference/sample_degseq.md),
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
[`sample_traits_callaway()`](https://r.igraph.org/reference/sample_traits_callaway.md),
[`sample_tree()`](https://r.igraph.org/reference/sample_tree.md)

## Author

Gabor Csardi <csardi.gabor@gmail.com>

## Examples

``` r

## A randomly generated  graph
lpvs <- matrix(rnorm(200), 20, 10)
lpvs <- apply(lpvs, 2, function(x) {
  return(abs(x) / sqrt(sum(x^2)))
})
g <- sample_dot_product(lpvs)
g
#> ── <igraph> ───────────────────────────────────────────────────────── bc87a77 ──
#> ℹ undirected
#> ℹ 10 vertices · 35 edges
#> 
#> ── Edges ───────────────────────────────────────────────────────────────────────
#>  [1] 1 ─ 2   1 ─ 4   1 ─ 6   1 ─ 7   1 ─ 8   1 ─ 9   1 ─ 10  2 ─ 4   2 ─ 5  
#> [10] 2 ─ 6   2 ─ 7   2 ─ 9   3 ─ 4   3 ─ 5   3 ─ 6   3 ─ 7   3 ─ 8   3 ─ 9  
#> [19] 4 ─ 5   4 ─ 6   4 ─ 7   4 ─ 8   4 ─ 9   4 ─ 10  5 ─ 6   5 ─ 8   5 ─ 9  
#> [28] 6 ─ 7   6 ─ 9   6 ─ 10  7 ─ 8   7 ─ 9   7 ─ 10  8 ─ 9   8 ─ 10 

## Sample latent vectors from the surface of the unit sphere
lpvs2 <- sample_sphere_surface(dim = 5, n = 20)
g2 <- sample_dot_product(lpvs2)
g2
#> ── <igraph> ───────────────────────────────────────────────────────── 84eae14 ──
#> ℹ undirected
#> ℹ 20 vertices · 141 edges
#> 
#> ── Edges ───────────────────────────────────────────────────────────────────────
#>   [1] 1 ─ 4    1 ─ 5    1 ─ 6    1 ─ 8    1 ─ 10   1 ─ 11   1 ─ 12   1 ─ 15  
#>   [9] 1 ─ 16   1 ─ 17   1 ─ 18   1 ─ 19   2 ─ 3    2 ─ 6    2 ─ 8    2 ─ 9   
#>  [17] 2 ─ 11   2 ─ 12   2 ─ 13   2 ─ 15   2 ─ 17   2 ─ 18   2 ─ 19   3 ─ 4   
#>  [25] 3 ─ 7    3 ─ 8    3 ─ 9    3 ─ 10   3 ─ 11   3 ─ 12   3 ─ 13   3 ─ 14  
#>  [33] 3 ─ 15   3 ─ 16   3 ─ 18   4 ─ 5    4 ─ 6    4 ─ 7    4 ─ 8    4 ─ 9   
#>  [41] 4 ─ 10   4 ─ 11   4 ─ 12   4 ─ 13   4 ─ 15   4 ─ 16   4 ─ 17   4 ─ 18  
#>  [49] 4 ─ 19   4 ─ 20   5 ─ 6    5 ─ 7    5 ─ 8    5 ─ 9    5 ─ 11   5 ─ 12  
#>  [57] 5 ─ 13   5 ─ 14   5 ─ 15   5 ─ 16   5 ─ 17   5 ─ 18   5 ─ 19   5 ─ 20  
#>  [65] 6 ─ 8    6 ─ 9    6 ─ 10   6 ─ 11   6 ─ 12   6 ─ 13   6 ─ 15   6 ─ 16  
#>  [73] 6 ─ 19   7 ─ 8    7 ─ 9    7 ─ 10   7 ─ 11   7 ─ 12   7 ─ 13   7 ─ 14  
#> + ... omitted several edges
```
