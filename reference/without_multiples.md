# Constructor modifier to drop multiple edges

Constructor modifier to drop multiple edges

## Usage

``` r
without_multiples()
```

## See also

Constructor modifiers (and related functions):
[`make_()`](https://r.igraph.org/reference/make_.md),
[`sample_()`](https://r.igraph.org/reference/sample_.md),
[`simplified()`](https://r.igraph.org/reference/simplified.md),
[`with_edge_()`](https://r.igraph.org/reference/with_edge_.md),
[`with_graph_()`](https://r.igraph.org/reference/with_graph_.md),
[`with_vertex_()`](https://r.igraph.org/reference/with_vertex_.md),
[`without_attr()`](https://r.igraph.org/reference/without_attr.md),
[`without_loops()`](https://r.igraph.org/reference/without_loops.md)

## Examples

``` r
sample_(pa(10, m = 3, algorithm = "bag", directed = TRUE))
#> ── <igraph> Barabasi graph ────────────────────────────────────────── ebcacef ──
#> ℹ directed
#> ℹ 10 vertices · 27 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → graph:  name <chr>, power <dbl>, m <dbl>, zero.appeal <dbl>, algorithm <chr>
#> 
#> ── Edges ───────────────────────────────────────────────────────────────────────
#>  [1] 2 → 1   2 → 1   2 → 1   3 → 1   3 → 1   3 → 1   4 → 1   4 → 1   4 → 2  
#> [10] 5 → 4   5 → 1   5 → 1   6 → 4   6 → 3   6 → 5   7 → 5   7 → 1   7 → 1  
#> [19] 8 → 1   8 → 3   8 → 1   9 → 7   9 → 4   9 → 7   10 → 1  10 → 3  10 → 1 
sample_(pa(10, m = 3, algorithm = "bag", directed = TRUE), without_multiples())
#> ── <igraph> Barabasi graph ────────────────────────────────────────── a841b18 ──
#> ℹ directed
#> ℹ 10 vertices · 18 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → graph:  name <chr>, power <dbl>, m <dbl>, zero.appeal <dbl>, algorithm <chr>
#> 
#> ── Edges ───────────────────────────────────────────────────────────────────────
#>  [1] 2 → 1   3 → 1   3 → 2   4 → 1   4 → 3   5 → 2   6 → 1   6 → 2   7 → 1  
#> [10] 7 → 2   8 → 2   8 → 3   8 → 7   9 → 1   9 → 3   9 → 5   10 → 1  10 → 5 
```
