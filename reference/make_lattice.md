# Create a lattice graph

`make_lattice()` is a flexible function, it can create lattices of
arbitrary dimensions, periodic or aperiodic ones. It has two forms. In
the first form you only supply `dimvector`, but not `length` and `dim`.
In the second form you omit `dimvector` and supply `length` and `dim`.

## Usage

``` r
make_lattice(
  dimvector = NULL,
  length = NULL,
  dim = NULL,
  nei = 1,
  directed = FALSE,
  mutual = FALSE,
  periodic = FALSE,
  circular = deprecated()
)

lattice(
  dimvector = NULL,
  length = NULL,
  dim = NULL,
  nei = 1,
  directed = FALSE,
  mutual = FALSE,
  periodic = FALSE,
  circular = deprecated()
)
```

## Arguments

- dimvector:

  A vector giving the size of the lattice in each dimension.

- length:

  Integer constant, for regular lattices, the size of the lattice in
  each dimension.

- dim:

  Integer constant, the dimension of the lattice.

- nei:

  The distance within which (inclusive) the neighbors on the lattice
  will be connected. This parameter is not used right now.

- directed:

  Whether to create a directed lattice.

- mutual:

  Logical, if `TRUE` directed lattices will be mutually connected.

- periodic:

  Logical vector, defines whether the generated lattice is periodic
  along each dimension. This parameter may also be a single logical
  which will be extended to a logical vector of \`dimvector“ length.

- circular:

  Deprecated, use `periodic` instead.

## Value

An igraph graph.

## Details

The vertices are ordered with the first dimension varying fastest, like
the rows of [`expand.grid()`](https://rdrr.io/r/base/expand.grid.html).
In a lattice with `dimvector = c(d1, d2, d3)`, the vertex at position
`(i1, i2, i3)` (counted from 1 in each dimension) has the ID
`i1 + (i2 - 1) * d1 + (i3 - 1) * d1 * d2`, and the same pattern holds
for any number of dimensions. The graph has no vertex names; the
examples show how to add names that give the position of each vertex.

## Related documentation in the C library

[`square_lattice()`](https://igraph.org/c/html/1.0.1/igraph-Generators.html#igraph_square_lattice)

## See also

Other deterministic constructors:
[`graph_from_atlas()`](https://r.igraph.org/reference/graph_from_atlas.md),
[`graph_from_edgelist()`](https://r.igraph.org/reference/graph_from_edgelist.md),
[`graph_from_literal()`](https://r.igraph.org/reference/graph_from_literal.md),
[`make_()`](https://r.igraph.org/reference/make_.md),
[`make_chordal_ring()`](https://r.igraph.org/reference/make_chordal_ring.md),
[`make_circulant()`](https://r.igraph.org/reference/make_circulant.md),
[`make_empty_graph()`](https://r.igraph.org/reference/make_empty_graph.md),
[`make_full_citation_graph()`](https://r.igraph.org/reference/make_full_citation_graph.md),
[`make_full_graph()`](https://r.igraph.org/reference/make_full_graph.md),
[`make_full_multipartite()`](https://r.igraph.org/reference/make_full_multipartite.md),
[`make_graph()`](https://r.igraph.org/reference/make_graph.md),
[`make_ring()`](https://r.igraph.org/reference/make_ring.md),
[`make_star()`](https://r.igraph.org/reference/make_star.md),
[`make_tree()`](https://r.igraph.org/reference/make_tree.md),
[`make_turan()`](https://r.igraph.org/reference/make_turan.md),
[`make_wheel()`](https://r.igraph.org/reference/make_wheel.md)

## Examples

``` r
make_lattice(c(5, 5, 5))
#> ── <igraph> Lattice graph ─────────────────────────────────────────── 7e99731 ──
#> ℹ undirected
#> ℹ 125 vertices · 300 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → graph:  name <chr>, dimvector <dbl>, nei <dbl>, mutual <lgl>, circular <lgl>
#> 
#> ── Edges ───────────────────────────────────────────────────────────────────────
#>   [1] 1 ─ 2    1 ─ 6    1 ─ 26   2 ─ 3    2 ─ 7    2 ─ 27   3 ─ 4    3 ─ 8   
#>   [9] 3 ─ 28   4 ─ 5    4 ─ 9    4 ─ 29   5 ─ 10   5 ─ 30   6 ─ 7    6 ─ 11  
#>  [17] 6 ─ 31   7 ─ 8    7 ─ 12   7 ─ 32   8 ─ 9    8 ─ 13   8 ─ 33   9 ─ 10  
#>  [25] 9 ─ 14   9 ─ 34   10 ─ 15  10 ─ 35  11 ─ 12  11 ─ 16  11 ─ 36  12 ─ 13 
#>  [33] 12 ─ 17  12 ─ 37  13 ─ 14  13 ─ 18  13 ─ 38  14 ─ 15  14 ─ 19  14 ─ 39 
#>  [41] 15 ─ 20  15 ─ 40  16 ─ 17  16 ─ 21  16 ─ 41  17 ─ 18  17 ─ 22  17 ─ 42 
#>  [49] 18 ─ 19  18 ─ 23  18 ─ 43  19 ─ 20  19 ─ 24  19 ─ 44  20 ─ 25  20 ─ 45 
#>  [57] 21 ─ 22  21 ─ 46  22 ─ 23  22 ─ 47  23 ─ 24  23 ─ 48  24 ─ 25  24 ─ 49 
#>  [65] 25 ─ 50  26 ─ 27  26 ─ 31  26 ─ 51  27 ─ 28  27 ─ 32  27 ─ 52  28 ─ 29 
#>  [73] 28 ─ 33  28 ─ 53  29 ─ 30  29 ─ 34  29 ─ 54  30 ─ 35  30 ─ 55  31 ─ 32 
#> + ... omitted several edges
make_lattice(length = 5, dim = 3)
#> ── <igraph> Lattice graph ─────────────────────────────────────────── 22d0aec ──
#> ℹ undirected
#> ℹ 125 vertices · 300 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → graph:  name <chr>, dimvector <dbl>, nei <dbl>, mutual <lgl>, circular <lgl>
#> 
#> ── Edges ───────────────────────────────────────────────────────────────────────
#>   [1] 1 ─ 2    1 ─ 6    1 ─ 26   2 ─ 3    2 ─ 7    2 ─ 27   3 ─ 4    3 ─ 8   
#>   [9] 3 ─ 28   4 ─ 5    4 ─ 9    4 ─ 29   5 ─ 10   5 ─ 30   6 ─ 7    6 ─ 11  
#>  [17] 6 ─ 31   7 ─ 8    7 ─ 12   7 ─ 32   8 ─ 9    8 ─ 13   8 ─ 33   9 ─ 10  
#>  [25] 9 ─ 14   9 ─ 34   10 ─ 15  10 ─ 35  11 ─ 12  11 ─ 16  11 ─ 36  12 ─ 13 
#>  [33] 12 ─ 17  12 ─ 37  13 ─ 14  13 ─ 18  13 ─ 38  14 ─ 15  14 ─ 19  14 ─ 39 
#>  [41] 15 ─ 20  15 ─ 40  16 ─ 17  16 ─ 21  16 ─ 41  17 ─ 18  17 ─ 22  17 ─ 42 
#>  [49] 18 ─ 19  18 ─ 23  18 ─ 43  19 ─ 20  19 ─ 24  19 ─ 44  20 ─ 25  20 ─ 45 
#>  [57] 21 ─ 22  21 ─ 46  22 ─ 23  22 ─ 47  23 ─ 24  23 ─ 48  24 ─ 25  24 ─ 49 
#>  [65] 25 ─ 50  26 ─ 27  26 ─ 31  26 ─ 51  27 ─ 28  27 ─ 32  27 ─ 52  28 ─ 29 
#>  [73] 28 ─ 33  28 ─ 53  29 ─ 30  29 ─ 34  29 ─ 54  30 ─ 35  30 ─ 55  31 ─ 32 
#> + ... omitted several edges

# Name the vertices by their position in the lattice
dims <- c(3, 2)
g <- make_lattice(dims)
pos <- expand.grid(row = seq_len(dims[1]), col = seq_len(dims[2]))
V(g)$name <- paste0("(", pos$row, ",", pos$col, ")")
g
#> ── <igraph> Lattice graph ─────────────────────────────────────────── 2038569 ──
#> ℹ undirected · named
#> ℹ 6 vertices · 7 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → graph:  name <chr>, dimvector <dbl>, nei <dbl>, mutual <lgl>, circular <lgl>
#> → vertex: name <chr>
#> 
#> ── Edges (vertex names) ────────────────────────────────────────────────────────
#> [1] (1,1) ─ (2,1)  (1,1) ─ (1,2)  (2,1) ─ (3,1)  (2,1) ─ (2,2)  (3,1) ─ (3,2) 
#> [6] (1,2) ─ (2,2)  (2,2) ─ (3,2) 
```
