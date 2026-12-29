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
#> g1        p=   0  
#> '- g16    p=0.22  9 
#>    '- g3  p=0.12  6  8  7  1  3  4  10 2  5 
#> '- g14    p=0.56  19
#>    '- g2  p=0.75  12 18 14 20 11 15 17 13 16

# The consensus tree for it
consensus_tree(g, hrg = hrg, start = TRUE, n_samples = 100)
#> $parents
#>  [1] 20 20 20 20 20 20 20 20 20 20 21 21 21 21 21 21 21 21 21 21 22 22 -1
#> 
#> $weights
#> [1]  85  99 100
#> 
#> $hrg
#> $hrg$left
#>  [1] -16 -13 -10   0  -7 -11  10  -9  12 -17   1  -4 -15  -2 -18  -3 -12  -5  -6
#> 
#> $hrg$right
#>  [1] -14  15   4 -19  13   3  19  14  16   5   9   6  11  18  -8   8   7  17   2
#> 
#> $hrg$prob
#>  [1] 0.0000000 0.7500000 0.1250000 1.0000000 1.0000000 0.0000000 1.0000000
#>  [8] 1.0000000 1.0000000 0.7142857 0.0000000 0.0000000 1.0000000 0.5555556
#> [15] 0.1666667 0.2222222 0.6666667 0.3333333 1.0000000
#> 
#> $hrg$edges
#>  [1] 0 6 1 4 2 0 1 2 1 5 0 0 7 5 2 2 4 1 3
#> 
#> $hrg$vertices
#>  [1] 20  9  9  5  3  3  2  3  2  8  2  6  8 10  7 10  7  4  4
#> 
#> 
```
