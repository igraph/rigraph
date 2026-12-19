# Rewiring edges of a graph

See the links below for the implemented rewiring methods.

## Usage

``` r
rewire(graph, with)
```

## Arguments

- graph:

  The graph to rewire

- with:

  A function call to one of the rewiring methods, see details below.

## Value

The rewired graph.

## See also

Other rewiring functions:
[`each_edge()`](https://r.igraph.org/reference/each_edge.md),
[`keeping_degseq()`](https://r.igraph.org/reference/keeping_degseq.md)

## Examples

``` r
g <- make_ring(10)
g %>%
  rewire(each_edge(p = 0.1, loops = FALSE)) %>%
  plot(layout = layout_in_circle)

print_all(rewire(g, with = keeping_degseq(n_iter = vcount(g) * 10)))
#> ── <igraph> Ring graph ────────────────────────────────────────────── 07cc450 ──
#> ℹ undirected
#> ℹ 10 vertices · 10 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → graph:  name <chr>, mutual <lgl>, circular <lgl>
#> 
#> ── Graph attributes ────────────────────────────────────────────────────────────
#> name:
#>   [1] "Ring graph"
#> mutual:
#>   [1] FALSE
#> circular:
#>   [1] TRUE
#> 
#> ── Edges ───────────────────────────────────────────────────────────────────────
#>  [1] 7 ─ 10  3 ─ 5   2 ─ 5   2 ─ 6   1 ─ 10  8 ─ 9   4 ─ 7   1 ─ 4   6 ─ 9  
#> [10] 3 ─ 8  
```
