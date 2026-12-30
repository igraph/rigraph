# Create a consensus tree from several hierarchical random graph models

`consensus_tree()` creates a consensus tree from several fitted
hierarchical random graph models, using phylogeny methods. If the
[`hrg()`](https://r.igraph.org/reference/hrg.md) argument is given and
`start` is set to `TRUE`, then it starts sampling from the given HRG.
Otherwise it optimizes the HRG log-likelihood first, and then samples
starting from the optimum.

## Usage

``` r
consensus_tree(graph, hrg = NULL, ..., start = FALSE, n_samples = 10000)
```

## Arguments

- graph:

  The graph the models were fitted to.

- hrg:

  A hierarchical random graph model, in the form of an `igraphHRG`
  object. `consensus_tree()` allows this to be `NULL` as well, then a
  HRG is fitted to the graph first, from a random starting point.

- ...:

  These dots are for future extensions and must be empty.

- start:

  Logical, whether to start the fitting/sampling from the supplied
  `igraphHRG` object, or from a random starting point.

- n_samples:

  Number of samples to use for consensus generation or missing edge
  prediction.

## Value

`consensus_tree()` returns a list of two objects. The first is an
`igraphHRGConsensus` object, the second is an `igraphHRG` object. The
`igraphHRGConsensus` object has the following members:

- parents:

  For each vertex, the ID of its parent vertex is stored, or zero, if
  the vertex is the root vertex in the tree. The first n vertex IDs
  (from 0) refer to the original vertices of the graph, the other IDs
  refer to vertex groups.

- weights:

  Numeric vector, counts the number of times a given tree split occurred
  in the generated network samples, for each internal vertices. The
  order is the same as in the `parents` vector.

## Related documentation in the C library

[`hrg_consensus()`](https://igraph.org/c/html/1.0.1/igraph-HRG.html#igraph_hrg_consensus)

## See also

Other hierarchical random graph functions:
[`fit_hrg()`](https://r.igraph.org/reference/fit_hrg.md),
[`hrg()`](https://r.igraph.org/reference/hrg.md),
[`hrg-methods`](https://r.igraph.org/reference/hrg-methods.md),
[`hrg_tree()`](https://r.igraph.org/reference/hrg_tree.md),
[`predict_edges()`](https://r.igraph.org/reference/predict_edges.md),
[`print.igraphHRG()`](https://r.igraph.org/reference/print.igraphHRG.md),
[`print.igraphHRGConsensus()`](https://r.igraph.org/reference/print.igraphHRGConsensus.md),
[`sample_hrg()`](https://r.igraph.org/reference/sample_hrg.md)

## Examples

``` r
# A graph with two dense groups
g <- sample_gnp(10, p = 1 / 2) + sample_gnp(10, p = 1 / 2)
hrg <- fit_hrg(g)
hrg
#> Hierarchical random graph, at level 3:
#> g1        p=    0  
#> '- g6     p= 0.33  5 
#>    '- g13 p= 0.45  6  10 1  8  3  7  2  9  4 
#> '- g15    p= 0.67  16
#>    '- g17 p=0.071  11 20 14 17 13 19 18 15 12

# The consensus tree for it
consensus_tree(g, hrg = hrg, start = TRUE, n_samples = 100)
#> $parents
#>  [1] 20 20 20 20 20 20 20 20 20 20 21 21 21 21 21 21 21 21 21 21 22 22 -1
#> 
#> $weights
#> [1]  97  96 100
#> 
#> $hrg
#> $hrg$left
#>  [1]  -6   0 -14  -2   2 -13  13  12  10   3  11  17 -16  -9 -17  -4  -3 -19   1
#> 
#> $hrg$right
#>  [1] -15   9 -12   5   7   4  19  16  -7   8  14  18 -18  -8  15  -5 -11 -10   6
#> 
#> $hrg$prob
#>  [1] 0.00000000 0.00000000 0.30000000 0.00000000 1.00000000 0.33333333
#>  [7] 1.00000000 1.00000000 0.50000000 0.00000000 0.00000000 0.00000000
#> [13] 0.45000000 0.66666667 0.66666667 1.00000000 0.07142857 0.50000000
#> [19] 0.00000000
#> 
#> $hrg$edges
#>  [1] 0 0 3 0 1 3 1 1 1 0 0 0 9 4 6 6 1 2 0
#> 
#> $hrg$vertices
#>  [1] 20  2  7  3  2 10  2  2  3  2  2  2  9  5 10  5  9  4  2
#> 
#> 
```
