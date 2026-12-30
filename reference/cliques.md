# Functions to find cliques, i.e. complete subgraphs in a graph

These functions find all, the largest or all the maximal cliques in an
undirected graph. The size of the largest clique can also be calculated.

Tests if all pairs within a set of vertices are adjacent, i.e. whether
they form a clique. An empty set and singleton set are considered to be
a clique.

## Usage

``` r
cliques(graph, min = 0, max = Inf, ..., callback = NULL)

largest_cliques(graph)

max_cliques(
  graph,
  min = 0,
  max = Inf,
  subset = NULL,
  file = NULL,
  ...,
  callback = NULL
)

count_max_cliques(graph, min = 0, max = Inf, ..., subset = NULL)

clique_num(graph)

largest_weighted_cliques(graph, ..., vertex_weights = NULL)

weighted_clique_num(graph, ..., vertex_weights = NULL)

clique_size_counts(graph, ..., min = 0, max = Inf, maximal = FALSE)

is_clique(graph, candidate, ..., directed = FALSE)
```

## Arguments

- graph:

  The input graph.

- min:

  Numeric constant, lower limit on the size of the cliques to find. The
  default `0` means no limit.

- max:

  Numeric constant, upper limit on the size of the cliques to find. The
  default `Inf` means no limit. `NULL` and `0` also mean no limit.

- ...:

  These dots are for future extensions and must be empty.

- callback:

  Optional function to call for each clique found. If provided, the
  function should accept one argument: `clique` (integer vector of
  vertex IDs in the clique, 1-based indexing). The function should
  return `FALSE` to continue the search or `TRUE` to stop it. If `NULL`
  (the default), all cliques are collected and returned as a list.

  **Important limitation:** Callback functions must NOT call any igraph
  functions (including simple queries like
  [`vcount()`](https://r.igraph.org/reference/gorder.md) or
  [`ecount()`](https://r.igraph.org/reference/gsize.md)). Doing so will
  cause R to crash due to reentrancy issues. Extract any needed graph
  information before calling the function with a callback, or use
  collector mode (the default) and process results afterward.

- subset:

  If not `NULL`, then it must be a vector of vertex IDs, numeric or
  symbolic if the graph is named. The algorithm is run from these
  vertices only, so only a subset of all maximal cliques is returned.
  See the Eppstein paper for details. This argument makes it possible to
  easily parallelize the finding of maximal cliques.

- file:

  If not `NULL`, then it must be a file name, i.e. a character scalar.
  The output of the algorithm is written to this file. (If it exists,
  then it will be overwritten.) Each clique will be a separate line in
  the file, given with the numeric IDs of its vertices, separated by
  whitespace. Vertex IDs in the file start from zero, not one.

- vertex_weights:

  Vertex weight vector. If the graph has a `weight` vertex attribute,
  then this is used by default. If the graph does not have a `weight`
  vertex attribute and this argument is `NULL`, then every vertex is
  assumed to have a weight of 1. Note that the current implementation of
  the weighted clique finder supports positive integer weights only.

- maximal:

  Specifies whether to look for all weighted cliques (`FALSE`) or only
  the maximal ones (`TRUE`).

- candidate:

  The vertex set to test for being a clique.

- directed:

  Whether to consider edge directions.

## Value

`cliques()` returns a list containing numeric vectors of vertex IDs if
`callback` is `NULL`. Each list element is a clique, i.e. a vertex
sequence of class [igraph.vs](https://r.igraph.org/reference/V.md). If
`callback` is provided, returns `NULL` invisibly.

`largest_cliques()` and `clique_num()` return a list containing numeric
vectors of vertex IDs. Each list element is a clique, i.e. a vertex
sequence of class [igraph.vs](https://r.igraph.org/reference/V.md).

`max_cliques()` returns `NULL`, invisibly, if its `file` argument is not
`NULL`. The output is written to the specified file in this case.

`clique_num()` and `count_max_cliques()` return an integer scalar.

`clique_size_counts()` returns a numeric vector with the clique sizes
such that the i-th item belongs to cliques of size i. Trailing zeros are
currently truncated, but this might change in future versions.

`is_clique()` returns `TRUE` if the candidate vertex set forms a clique.

## Details

`cliques()` find all complete subgraphs in the input graph, obeying the
size limitations given in the `min` and `max` arguments.

`largest_cliques()` finds all largest cliques in the input graph. A
clique is largest if there is no other clique including more vertices.

`max_cliques()` finds all maximal cliques in the input graph. A clique
is maximal if it cannot be extended to a larger clique. The largest
cliques are always maximal, but a maximal clique is not necessarily the
largest.

`count_max_cliques()` counts the maximal cliques.

`clique_num()` calculates the size of the largest clique(s).

`clique_size_counts()` returns a numeric vector representing a histogram
of clique sizes, between the given minimum and maximum clique size.

`is_clique()` tests whether all pairs within a vertex set are connected.

## Related documentation in the C library

[`cliques_callback()`](https://igraph.org/c/html/1.0.1/igraph-Cliques.html#igraph_cliques_callback),
[`cliques()`](https://igraph.org/c/html/1.0.1/igraph-Cliques.html#igraph_cliques),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`largest_cliques()`](https://igraph.org/c/html/1.0.1/igraph-Cliques.html#igraph_largest_cliques),
[`maximal_cliques_callback()`](https://igraph.org/c/html/1.0.1/igraph-Cliques.html#igraph_maximal_cliques_callback),
[`clique_number()`](https://igraph.org/c/html/1.0.1/igraph-Cliques.html#igraph_clique_number),
[`largest_weighted_cliques()`](https://igraph.org/c/html/1.0.1/igraph-Cliques.html#igraph_largest_weighted_cliques),
[`weighted_clique_number()`](https://igraph.org/c/html/1.0.1/igraph-Cliques.html#igraph_weighted_clique_number),
[`clique_size_hist()`](https://igraph.org/c/html/1.0.1/igraph-Cliques.html#igraph_clique_size_hist),
[`maximal_cliques_hist()`](https://igraph.org/c/html/1.0.1/igraph-Cliques.html#igraph_maximal_cliques_hist),
[`is_clique()`](https://igraph.org/c/html/1.0.1/igraph-Cliques.html#igraph_is_clique)

## References

For maximal cliques the following algorithm is implemented: David
Eppstein, Maarten Loffler, Darren Strash: Listing All Maximal Cliques in
Sparse Graphs in Near-optimal Time. <https://arxiv.org/abs/1006.5440>

## See also

Other cliques:
[`is_complete()`](https://r.igraph.org/reference/is_complete.md),
[`ivs()`](https://r.igraph.org/reference/ivs.md),
[`weighted_cliques()`](https://r.igraph.org/reference/weighted_cliques.md)

## Author

Tamas Nepusz <ntamas@gmail.com> and Gabor Csardi
<csardi.gabor@gmail.com>

## Examples

``` r

# this usually contains cliques of size six
g <- sample_gnp(100, 0.3)
clique_num(g)
#> [1] 6
cliques(g, min = 6)
#> [[1]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  6  7 20 76 87 94
#> 
#> [[2]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  7 20 28 53 76 94
#> 
#> [[3]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1] 17 24 50 57 87 93
#> 
#> [[4]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  8 15 31 40 56 63
#> 
#> [[5]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  8 31 40 56 63 97
#> 
#> [[6]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  8 13 68 69 75 97
#> 
#> [[7]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  8 13 56 68 75 97
#> 
#> [[8]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1] 56 63 68 81 82 97
#> 
#> [[9]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1] 15 28 31 66 85 93
#> 
#> [[10]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  3 38 50 68 96 99
#> 
#> [[11]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  5 14 28 72 79 94
#> 
#> [[12]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  5 14 54 72 79 94
#> 
#> [[13]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  5 14 63 79 94 97
#> 
#> [[14]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  5 14 63 77 94 97
#> 
#> [[15]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  5 13 14 33 79 97
#> 
#> [[16]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  5 14 17 63 77 97
#> 
#> [[17]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  8 14 18 60 63 97
#> 
#> [[18]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1] 17 24 46 57 84 91
#> 
#> [[19]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1] 17 24 46 47 57 91
#> 
largest_cliques(g)
#> [[1]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  3 99 50 96 68 38
#> 
#> [[2]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  5 14 28 72 79 94
#> 
#> [[3]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  5 14 54 79 72 94
#> 
#> [[4]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  5 14 97 17 63 77
#> 
#> [[5]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  5 14 97 79 13 33
#> 
#> [[6]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  5 14 97 79 63 94
#> 
#> [[7]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  5 14 97 77 94 63
#> 
#> [[8]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  6  7 94 87 20 76
#> 
#> [[9]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  7 53 94 28 76 20
#> 
#> [[10]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  8 97 13 68 75 56
#> 
#> [[11]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  8 97 13 68 75 69
#> 
#> [[12]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  8 97 63 14 60 18
#> 
#> [[13]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  8 97 63 40 56 31
#> 
#> [[14]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1]  8 15 63 56 40 31
#> 
#> [[15]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1] 15 93 31 85 28 66
#> 
#> [[16]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1] 17 93 50 87 57 24
#> 
#> [[17]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1] 17 46 91 57 24 84
#> 
#> [[18]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1] 17 46 91 57 24 47
#> 
#> [[19]]
#> ── <vertex sequence> 6/100 · from eaaeb25 ──────────────────────────────────────
#> [1] 56 97 82 68 81 63
#> 

# To have a bit less maximal cliques, about 100-200 usually
g <- sample_gnp(100, 0.03)
max_cliques(g)
#> [[1]]
#> ── <vertex sequence> 1/100 · from 85a421d ──────────────────────────────────────
#> [1] 49
#> 
#> [[2]]
#> ── <vertex sequence> 1/100 · from 85a421d ──────────────────────────────────────
#> [1] 64
#> 
#> [[3]]
#> ── <vertex sequence> 1/100 · from 85a421d ──────────────────────────────────────
#> [1] 28
#> 
#> [[4]]
#> ── <vertex sequence> 1/100 · from 85a421d ──────────────────────────────────────
#> [1] 27
#> 
#> [[5]]
#> ── <vertex sequence> 1/100 · from 85a421d ──────────────────────────────────────
#> [1] 56
#> 
#> [[6]]
#> ── <vertex sequence> 1/100 · from 85a421d ──────────────────────────────────────
#> [1] 35
#> 
#> [[7]]
#> ── <vertex sequence> 1/100 · from 85a421d ──────────────────────────────────────
#> [1] 4
#> 
#> [[8]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 89 80
#> 
#> [[9]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 38 57
#> 
#> [[10]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 70  1
#> 
#> [[11]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 12 31
#> 
#> [[12]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 93 22
#> 
#> [[13]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 21 63
#> 
#> [[14]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 73 50
#> 
#> [[15]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 96 31
#> 
#> [[16]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 25 23
#> 
#> [[17]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 99 94
#> 
#> [[18]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 32 75
#> 
#> [[19]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 100  39
#> 
#> [[20]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 44 16
#> 
#> [[21]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 62 61
#> 
#> [[22]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 36  2
#> 
#> [[23]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 50 87
#> 
#> [[24]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 51  3
#> 
#> [[25]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 33 85
#> 
#> [[26]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 33 65
#> 
#> [[27]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 34 98
#> 
#> [[28]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 34 58
#> 
#> [[29]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 37 88
#> 
#> [[30]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 37 85
#> 
#> [[31]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 37 65
#> 
#> [[32]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 39 72
#> 
#> [[33]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 39 57
#> 
#> [[34]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 39 46
#> 
#> [[35]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 40 66
#> 
#> [[36]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 40 61
#> 
#> [[37]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 40 60
#> 
#> [[38]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 40 31
#> 
#> [[39]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 41 82
#> 
#> [[40]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 41 18
#> 
#> [[41]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 41  8
#> 
#> [[42]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 42 79
#> 
#> [[43]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 42 76
#> 
#> [[44]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 43 97
#> 
#> [[45]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 43 74
#> 
#> [[46]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 43 58
#> 
#> [[47]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 43 46
#> 
#> [[48]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 45 30
#> 
#> [[49]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 45 10
#> 
#> [[50]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 47 19
#> 
#> [[51]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 47  9
#> 
#> [[52]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 47  6
#> 
#> [[53]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 48 29
#> 
#> [[54]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 48  5
#> 
#> [[55]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 52 95
#> 
#> [[56]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 52  6
#> 
#> [[57]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 53 87
#> 
#> [[58]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 53  9
#> 
#> [[59]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 54 69
#> 
#> [[60]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 54 24
#> 
#> [[61]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 54  8
#> 
#> [[62]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 55 78
#> 
#> [[63]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 55 67
#> 
#> [[64]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 55 26
#> 
#> [[65]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 57 80
#> 
#> [[66]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 57 69
#> 
#> [[67]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 57  3
#> 
#> [[68]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 58 90
#> 
#> [[69]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 58 79
#> 
#> [[70]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 58 59
#> 
#> [[71]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 59 85
#> 
#> [[72]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 60 86
#> 
#> [[73]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 61 80
#> 
#> [[74]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 61 75
#> 
#> [[75]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 61 23
#> 
#> [[76]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 63 78
#> 
#> [[77]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 63 77
#> 
#> [[78]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 63 19
#> 
#> [[79]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 65 20
#> 
#> [[80]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 65 16
#> 
#> [[81]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 66 15
#> 
#> [[82]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 66 13
#> 
#> [[83]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 67 30
#> 
#> [[84]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 67 16
#> 
#> [[85]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 68 92
#> 
#> [[86]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 68 85
#> 
#> [[87]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 68 24
#> 
#> [[88]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 68  2
#> 
#> [[89]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 69  7
#> 
#> [[90]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 71 87
#> 
#> [[91]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 71 13
#> 
#> [[92]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 71 11
#> 
#> [[93]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 72 88
#> 
#> [[94]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 72 78
#> 
#> [[95]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 72  9
#> 
#> [[96]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 74 84
#> 
#> [[97]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 74 26
#> 
#> [[98]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 75 90
#> 
#> [[99]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 75 26
#> 
#> [[100]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 76 87
#> 
#> [[101]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 77 90
#> 
#> [[102]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 77 87
#> 
#> [[103]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 77 29
#> 
#> [[104]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 77  9
#> 
#> [[105]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 78 92
#> 
#> [[106]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 78 13
#> 
#> [[107]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 78  7
#> 
#> [[108]]
#> ── <vertex sequence> 3/100 · from 85a421d ──────────────────────────────────────
#> [1] 81 17 84
#> 
#> [[109]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 81  5
#> 
#> [[110]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 82 86
#> 
#> [[111]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 82 19
#> 
#> [[112]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 83 22
#> 
#> [[113]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 83 13
#> 
#> [[114]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 84 97
#> 
#> [[115]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 84 24
#> 
#> [[116]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 84 22
#> 
#> [[117]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 84 14
#> 
#> [[118]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 85 26
#> 
#> [[119]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 86 92
#> 
#> [[120]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 86 90
#> 
#> [[121]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 87 15
#> 
#> [[122]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 90 94
#> 
#> [[123]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 90 22
#> 
#> [[124]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 91 14
#> 
#> [[125]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 91 13
#> 
#> [[126]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 94 98
#> 
#> [[127]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 94 17
#> 
#> [[128]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 95 26
#> 
#> [[129]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 97 23
#> 
#> [[130]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 98 23
#> 
#> [[131]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 98  5
#> 
#> [[132]]
#> ── <vertex sequence> 3/100 · from 85a421d ──────────────────────────────────────
#> [1]  2 13 26
#> 
#> [[133]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1]  3 26
#> 
#> [[134]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1]  6 26
#> 
#> [[135]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1]  6 14
#> 
#> [[136]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 10 31
#> 
#> [[137]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 10 11
#> 
#> [[138]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 15 30
#> 
#> [[139]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 16 26
#> 
#> [[140]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 18 20
#> 
#> [[141]]
#> ── <vertex sequence> 2/100 · from 85a421d ──────────────────────────────────────
#> [1] 19 23
#> 

# Check that all returned vertex sets are indeed cliques
all(sapply(max_cliques(g), function (c) is_clique(g, c)))
#> [1] TRUE
```
