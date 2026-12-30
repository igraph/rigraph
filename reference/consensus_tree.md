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
#> '- g17    p=0.75  
#>    '- g9  p=0.44  10 2  1  4  9  8 
#>    '- g10 p=0.33  7  6  3  5 
#> '- g6     p=0.52  
#>    '- g12 p=0.25  11 13 18 15 17
#>    '- g7  p=   0  20 19 14 12 16

# The consensus tree for it
consensus_tree(g, hrg = hrg, start = TRUE, n_samples = 100)
#> $parents
#>  [1] 20 20 20 20 20 20 20 20 20 20 21 21 21 21 21 21 21 21 21 21 22 22 -1
#> 
#> $weights
#> [1] 100  97 100
#> 
#> $hrg
#> $hrg$left
#>  [1] -17  10 -16 -14  -4 -12  -5  14  -3 -11 -19  -2   7  11  12   0  -9   3   2
#> 
#> $hrg$right
#>  [1]  -6 -15   9  18  19  -7  15  17 -18   4   6  16   8  13  -8   1 -10 -13   5
#> 
#> $hrg$prob
#>  [1] 0.0000000 0.0000000 0.0000000 0.0000000 0.3333333 0.5200000 0.0000000
#>  [8] 0.0000000 0.4444444 0.3333333 1.0000000 0.2500000 1.0000000 1.0000000
#> [15] 1.0000000 1.0000000 0.7500000 0.5000000 1.0000000
#> 
#> $hrg$edges
#>  [1]  0  0  0  0  1 13  0  0  4  1  2  1  1  1  2  1 18  1  1
#> 
#> $hrg$vertices
#>  [1] 20  4  3  3  4 10  5  2  6  4  3  5  2  2  3  2 10  3  2
#> 
#> 
```
