# Functions to find weighted cliques, i.e. vertex-weighted complete subgraphs in a graph

These functions find all, the largest or all the maximal weighted
cliques in an undirected graph. The weight of a clique is the sum of the
weights of its vertices.

## Usage

``` r
weighted_cliques(
  graph,
  ...,
  vertex_weights = NULL,
  min_weight = 0,
  max_weight = Inf,
  maximal = FALSE
)
```

## Arguments

- graph:

  The input graph, directed graphs will be considered as undirected
  ones, multiple edges and loops are ignored.

- ...:

  These dots are for future extensions and must be empty.

- vertex_weights:

  Vertex weight vector. If the graph has a `weight` vertex attribute,
  then this is used by default. If the graph does not have a `weight`
  vertex attribute and this argument is `NULL`, then every vertex is
  assumed to have a weight of 1. Note that the current implementation of
  the weighted clique finder supports positive integer weights only.

- min_weight:

  Numeric constant, lower limit on the weight of the cliques to find.
  The default `0` means no limit.

- max_weight:

  Numeric constant, upper limit on the weight of the cliques to find.
  The default `Inf` means no limit. `NULL` and `0` also mean no limit.

- maximal:

  Specifies whether to look for all weighted cliques (`FALSE`) or only
  the maximal ones (`TRUE`).

## Value

`weighted_cliques()` and
[`largest_weighted_cliques()`](https://r.igraph.org/reference/cliques.md)
return a list containing numeric vectors of vertex IDs. Each list
element is a weighted clique, i.e. a vertex sequence of class
[igraph.vs](https://r.igraph.org/reference/V.md).

[`weighted_clique_num()`](https://r.igraph.org/reference/cliques.md)
returns an integer scalar.

## Details

`weighted_cliques()` finds all complete subgraphs in the input graph,
obeying the weight limitations given in the `min` and `max` arguments.

[`largest_weighted_cliques()`](https://r.igraph.org/reference/cliques.md)
finds all largest weighted cliques in the input graph. A clique is
largest if there is no other clique whose total weight is larger than
the weight of this clique.

[`weighted_clique_num()`](https://r.igraph.org/reference/cliques.md)
calculates the weight of the largest weighted clique(s).

## Related documentation in the C library

[`weighted_cliques()`](https://igraph.org/c/html/1.0.1/igraph-Cliques.html#igraph_weighted_cliques),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount)

## See also

Other cliques: [`cliques()`](https://r.igraph.org/reference/cliques.md),
[`is_complete()`](https://r.igraph.org/reference/is_complete.md),
[`ivs()`](https://r.igraph.org/reference/ivs.md)

## Author

Tamas Nepusz <ntamas@gmail.com> and Gabor Csardi
<csardi.gabor@gmail.com>

## Examples

``` r

g <- make_graph("zachary")
V(g)$weight <- 1
V(g)[c(1, 2, 3, 4, 14)]$weight <- 3
weighted_cliques(g)
#> [[1]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 34
#> 
#> [[2]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 33
#> 
#> [[3]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 33 34
#> 
#> [[4]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 8
#> 
#> [[5]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 9
#> 
#> [[6]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  9 33
#> 
#> [[7]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1]  9 33 34
#> 
#> [[8]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  9 34
#> 
#> [[9]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 32
#> 
#> [[10]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 32 33
#> 
#> [[11]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 32 33 34
#> 
#> [[12]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 32 34
#> 
#> [[13]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 22
#> 
#> [[14]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 20
#> 
#> [[15]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 20 34
#> 
#> [[16]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 18
#> 
#> [[17]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 13
#> 
#> [[18]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 7
#> 
#> [[19]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 28
#> 
#> [[20]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 28 34
#> 
#> [[21]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 11
#> 
#> [[22]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 6
#> 
#> [[23]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  6 11
#> 
#> [[24]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 6 7
#> 
#> [[25]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 31
#> 
#> [[26]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  9 31
#> 
#> [[27]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1]  9 31 33
#> 
#> [[28]]
#> ── <vertex sequence> 4/34 · from 9cea90c ───────────────────────────────────────
#> [1]  9 31 33 34
#> 
#> [[29]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1]  9 31 34
#> 
#> [[30]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 31 33
#> 
#> [[31]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 31 33 34
#> 
#> [[32]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 31 34
#> 
#> [[33]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 29
#> 
#> [[34]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 29 32
#> 
#> [[35]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 29 32 34
#> 
#> [[36]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 29 34
#> 
#> [[37]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 12
#> 
#> [[38]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 10
#> 
#> [[39]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 10 34
#> 
#> [[40]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 5
#> 
#> [[41]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  5 11
#> 
#> [[42]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 5 7
#> 
#> [[43]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 30
#> 
#> [[44]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 30 33
#> 
#> [[45]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 30 33 34
#> 
#> [[46]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 30 34
#> 
#> [[47]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 26
#> 
#> [[48]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 26 32
#> 
#> [[49]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 27
#> 
#> [[50]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 27 30
#> 
#> [[51]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 27 30 34
#> 
#> [[52]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 27 34
#> 
#> [[53]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 25
#> 
#> [[54]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 25 26
#> 
#> [[55]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 25 26 32
#> 
#> [[56]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 25 28
#> 
#> [[57]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 25 32
#> 
#> [[58]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 24
#> 
#> [[59]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 24 26
#> 
#> [[60]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 24 30
#> 
#> [[61]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 24 30 33
#> 
#> [[62]]
#> ── <vertex sequence> 4/34 · from 9cea90c ───────────────────────────────────────
#> [1] 24 30 33 34
#> 
#> [[63]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 24 30 34
#> 
#> [[64]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 24 28
#> 
#> [[65]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 24 28 34
#> 
#> [[66]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 24 33
#> 
#> [[67]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 24 33 34
#> 
#> [[68]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 24 34
#> 
#> [[69]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 23
#> 
#> [[70]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 23 33
#> 
#> [[71]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 23 33 34
#> 
#> [[72]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 23 34
#> 
#> [[73]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 21
#> 
#> [[74]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 21 33
#> 
#> [[75]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 21 33 34
#> 
#> [[76]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 21 34
#> 
#> [[77]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 19
#> 
#> [[78]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 19 33
#> 
#> [[79]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 19 33 34
#> 
#> [[80]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 19 34
#> 
#> [[81]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 17
#> 
#> [[82]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  6 17
#> 
#> [[83]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1]  6  7 17
#> 
#> [[84]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  7 17
#> 
#> [[85]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 16
#> 
#> [[86]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 16 33
#> 
#> [[87]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 16 33 34
#> 
#> [[88]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 16 34
#> 
#> [[89]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 15
#> 
#> [[90]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 15 33
#> 
#> [[91]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 15 33 34
#> 
#> [[92]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 15 34
#> 
#> [[93]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 14
#> 
#> [[94]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 14 34
#> 
#> [[95]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 4
#> 
#> [[96]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  4 14
#> 
#> [[97]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  4 13
#> 
#> [[98]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 4 8
#> 
#> [[99]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 3
#> 
#> [[100]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 3 4
#> 
#> [[101]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1]  3  4 14
#> 
#> [[102]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 3 4 8
#> 
#> [[103]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  3 14
#> 
#> [[104]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  3 10
#> 
#> [[105]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  3 29
#> 
#> [[106]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  3 28
#> 
#> [[107]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 3 9
#> 
#> [[108]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1]  3  9 33
#> 
#> [[109]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 3 8
#> 
#> [[110]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  3 33
#> 
#> [[111]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 2
#> 
#> [[112]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 2 3
#> 
#> [[113]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 2 3 4
#> 
#> [[114]]
#> ── <vertex sequence> 4/34 · from 9cea90c ───────────────────────────────────────
#> [1]  2  3  4 14
#> 
#> [[115]]
#> ── <vertex sequence> 4/34 · from 9cea90c ───────────────────────────────────────
#> [1] 2 3 4 8
#> 
#> [[116]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1]  2  3 14
#> 
#> [[117]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 2 3 8
#> 
#> [[118]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 2 4
#> 
#> [[119]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1]  2  4 14
#> 
#> [[120]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 2 4 8
#> 
#> [[121]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  2 14
#> 
#> [[122]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  2 31
#> 
#> [[123]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  2 18
#> 
#> [[124]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  2 20
#> 
#> [[125]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  2 22
#> 
#> [[126]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 2 8
#> 
#> [[127]]
#> ── <vertex sequence> 1/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1
#> 
#> [[128]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 2
#> 
#> [[129]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 2 3
#> 
#> [[130]]
#> ── <vertex sequence> 4/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 2 3 4
#> 
#> [[131]]
#> ── <vertex sequence> 5/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1  2  3  4 14
#> 
#> [[132]]
#> ── <vertex sequence> 5/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 2 3 4 8
#> 
#> [[133]]
#> ── <vertex sequence> 4/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1  2  3 14
#> 
#> [[134]]
#> ── <vertex sequence> 4/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 2 3 8
#> 
#> [[135]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 2 4
#> 
#> [[136]]
#> ── <vertex sequence> 4/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1  2  4 14
#> 
#> [[137]]
#> ── <vertex sequence> 4/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 2 4 8
#> 
#> [[138]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1  2 14
#> 
#> [[139]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1  2 18
#> 
#> [[140]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1  2 20
#> 
#> [[141]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1  2 22
#> 
#> [[142]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 2 8
#> 
#> [[143]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 3
#> 
#> [[144]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 3 4
#> 
#> [[145]]
#> ── <vertex sequence> 4/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1  3  4 14
#> 
#> [[146]]
#> ── <vertex sequence> 4/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 3 4 8
#> 
#> [[147]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1  3 14
#> 
#> [[148]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 3 9
#> 
#> [[149]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 3 8
#> 
#> [[150]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 4
#> 
#> [[151]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1  4 14
#> 
#> [[152]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1  4 13
#> 
#> [[153]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 4 8
#> 
#> [[154]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1 14
#> 
#> [[155]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 5
#> 
#> [[156]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1  5 11
#> 
#> [[157]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 5 7
#> 
#> [[158]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1 12
#> 
#> [[159]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 6
#> 
#> [[160]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1  6 11
#> 
#> [[161]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 6 7
#> 
#> [[162]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1 11
#> 
#> [[163]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 7
#> 
#> [[164]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1 13
#> 
#> [[165]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1 18
#> 
#> [[166]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1 20
#> 
#> [[167]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1 22
#> 
#> [[168]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1 32
#> 
#> [[169]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 9
#> 
#> [[170]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 8
#> 
weighted_cliques(g, maximal = TRUE)
#> [[1]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 32 33 34
#> 
#> [[2]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 20 34
#> 
#> [[3]]
#> ── <vertex sequence> 4/34 · from 9cea90c ───────────────────────────────────────
#> [1]  9 31 33 34
#> 
#> [[4]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 29 32 34
#> 
#> [[5]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 10 34
#> 
#> [[6]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 27 30 34
#> 
#> [[7]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 25 26 32
#> 
#> [[8]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 25 28
#> 
#> [[9]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 24 26
#> 
#> [[10]]
#> ── <vertex sequence> 4/34 · from 9cea90c ───────────────────────────────────────
#> [1] 24 30 33 34
#> 
#> [[11]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 24 28 34
#> 
#> [[12]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 23 33 34
#> 
#> [[13]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 21 33 34
#> 
#> [[14]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 19 33 34
#> 
#> [[15]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1]  6  7 17
#> 
#> [[16]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 16 33 34
#> 
#> [[17]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 15 33 34
#> 
#> [[18]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1] 14 34
#> 
#> [[19]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  3 10
#> 
#> [[20]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  3 29
#> 
#> [[21]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  3 28
#> 
#> [[22]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1]  3  9 33
#> 
#> [[23]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  2 31
#> 
#> [[24]]
#> ── <vertex sequence> 5/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1  2  3  4 14
#> 
#> [[25]]
#> ── <vertex sequence> 5/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 2 3 4 8
#> 
#> [[26]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1  2 18
#> 
#> [[27]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1  2 20
#> 
#> [[28]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1  2 22
#> 
#> [[29]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 3 9
#> 
#> [[30]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1  4 13
#> 
#> [[31]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1  5 11
#> 
#> [[32]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 5 7
#> 
#> [[33]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1 12
#> 
#> [[34]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1  6 11
#> 
#> [[35]]
#> ── <vertex sequence> 3/34 · from 9cea90c ───────────────────────────────────────
#> [1] 1 6 7
#> 
#> [[36]]
#> ── <vertex sequence> 2/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1 32
#> 
largest_weighted_cliques(g)
#> [[1]]
#> ── <vertex sequence> 5/34 · from 9cea90c ───────────────────────────────────────
#> [1]  1  2  3  4 14
#> 
weighted_clique_num(g)
#> [1] 15
```
