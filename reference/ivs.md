# Independent vertex sets

A vertex set is called independent if there no edges between any two
vertices in it. These functions find independent vertex sets in
undirected graphs

## Usage

``` r
ivs(graph, min = 0, max = Inf)

largest_ivs(graph)

max_ivs(graph)

ivs_size(graph)

independence_number(graph)

is_ivs(graph, candidate)
```

## Arguments

- graph:

  The input graph.

- min:

  Numeric constant, limit for the minimum size of the independent vertex
  sets to find. The default `0` means no limit.

- max:

  Numeric constant, limit for the maximum size of the independent vertex
  sets to find. The default `Inf` means no limit. `NULL` and `0` also
  mean no limit.

- candidate:

  The vertex set to test for being an independent set.

## Value

`ivs()`, `largest_ivs()` and `max_ivs()` return a list containing
numeric vertex IDs, each list element is an independent vertex set.

`ivs_size()` returns an integer constant.

`is_ivs()` returns `TRUE` if the candidate vertex set forms an
independent set.

## Details

`ivs()` finds all independent vertex sets in the network, obeying the
size limitations given in the `min` and `max` arguments.

`largest_ivs()` finds the largest independent vertex sets in the graph.
An independent vertex set is largest if there is no independent vertex
set with more vertices.

`max_ivs()` finds the maximal independent vertex sets in the graph. An
independent vertex set is maximal if it cannot be extended to a larger
independent vertex set. The largest independent vertex sets are maximal,
but the opposite is not always true.

`ivs_size()` calculate the size of the largest independent vertex
set(s).

`independence_number()` is an alias for `ivs_size()`.

These functions use the algorithm described by Tsukiyama et al., see
reference below.

`is_ivs()` tests if no pairs within a vertex set are connected.

## Related documentation in the C library

[`independent_vertex_sets()`](https://igraph.org/c/html/1.0.1/igraph-Cliques.html#igraph_independent_vertex_sets),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`largest_independent_vertex_sets()`](https://igraph.org/c/html/1.0.1/igraph-Cliques.html#igraph_largest_independent_vertex_sets),
[`maximal_independent_vertex_sets()`](https://igraph.org/c/html/1.0.1/igraph-Cliques.html#igraph_maximal_independent_vertex_sets),
[`independence_number()`](https://igraph.org/c/html/1.0.1/igraph-Cliques.html#igraph_independence_number),
[`is_independent_vertex_set()`](https://igraph.org/c/html/1.0.1/igraph-Cliques.html#igraph_is_independent_vertex_set)

## References

S. Tsukiyama, M. Ide, H. Ariyoshi and I. Shirawaka. A new algorithm for
generating all the maximal independent sets. *SIAM J Computing*,
6:505–517, 1977.

## See also

Other cliques: [`cliques()`](https://r.igraph.org/reference/cliques.md),
[`is_complete()`](https://r.igraph.org/reference/is_complete.md),
[`weighted_cliques()`](https://r.igraph.org/reference/weighted_cliques.md)

## Author

Tamas Nepusz <ntamas@gmail.com> ported it from the Very Nauty Graph
Library by Keith Briggs (<https://keithbriggs.info/>) and Gabor Csardi
<csardi.gabor@gmail.com> wrote the R interface and this manual page.

## Examples

``` r

# Do not run, takes a couple of seconds

# A quite dense graph
set.seed(42)
g <- sample_gnp(100, 0.9)
ivs_size(g)
#> [1] 4
ivs(g, min = ivs_size(g))
#> [[1]]
#> ── <vertex sequence> 4/100 · from 7e7cf58 ──────────────────────────────────────
#> [1]  7 37 55 56
#> 
#> [[2]]
#> ── <vertex sequence> 4/100 · from 7e7cf58 ──────────────────────────────────────
#> [1]  7 55 56 69
#> 
#> [[3]]
#> ── <vertex sequence> 4/100 · from 7e7cf58 ──────────────────────────────────────
#> [1]  7 56 69 74
#> 
#> [[4]]
#> ── <vertex sequence> 4/100 · from 7e7cf58 ──────────────────────────────────────
#> [1]  8 15 73 80
#> 
#> [[5]]
#> ── <vertex sequence> 4/100 · from 7e7cf58 ──────────────────────────────────────
#> [1]  8 15 73 84
#> 
#> [[6]]
#> ── <vertex sequence> 4/100 · from 7e7cf58 ──────────────────────────────────────
#> [1] 13 16 37 40
#> 
#> [[7]]
#> ── <vertex sequence> 4/100 · from 7e7cf58 ──────────────────────────────────────
#> [1] 21 32 45 61
#> 
#> [[8]]
#> ── <vertex sequence> 4/100 · from 7e7cf58 ──────────────────────────────────────
#> [1] 22 55 56 64
#> 
#> [[9]]
#> ── <vertex sequence> 4/100 · from 7e7cf58 ──────────────────────────────────────
#> [1] 23 69 75 90
#> 
largest_ivs(g)
#> [[1]]
#> ── <vertex sequence> 4/100 · from 7e7cf58 ──────────────────────────────────────
#> [1] 21 32 45 61
#> 
#> [[2]]
#> ── <vertex sequence> 4/100 · from 7e7cf58 ──────────────────────────────────────
#> [1]  7 37 55 56
#> 
#> [[3]]
#> ── <vertex sequence> 4/100 · from 7e7cf58 ──────────────────────────────────────
#> [1]  7 55 56 69
#> 
#> [[4]]
#> ── <vertex sequence> 4/100 · from 7e7cf58 ──────────────────────────────────────
#> [1]  7 56 69 74
#> 
#> [[5]]
#> ── <vertex sequence> 4/100 · from 7e7cf58 ──────────────────────────────────────
#> [1]  8 15 73 80
#> 
#> [[6]]
#> ── <vertex sequence> 4/100 · from 7e7cf58 ──────────────────────────────────────
#> [1]  8 15 73 84
#> 
#> [[7]]
#> ── <vertex sequence> 4/100 · from 7e7cf58 ──────────────────────────────────────
#> [1] 22 55 56 64
#> 
#> [[8]]
#> ── <vertex sequence> 4/100 · from 7e7cf58 ──────────────────────────────────────
#> [1] 23 69 75 90
#> 
#> [[9]]
#> ── <vertex sequence> 4/100 · from 7e7cf58 ──────────────────────────────────────
#> [1] 13 16 37 40
#> 
# Empty graph
induced_subgraph(g, largest_ivs(g)[[1]])
#> ── <igraph> Erdos-Renyi (gnp) graph ───────────────────────────────── 7bef280 ──
#> ℹ undirected
#> ℹ 4 vertices · 0 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → graph:  name <chr>, type <chr>, loops <lgl>, p <dbl>

length(max_ivs(g))
#> [1] 326
```
