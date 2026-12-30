# Graph motifs

Graph motifs are small connected induced subgraphs with a well-defined
structure. These functions search a graph for various motifs.

## Usage

``` r
sample_motifs(
  graph,
  size = 3,
  ...,
  cut_prob = NULL,
  sample_size = NULL,
  sample = NULL
)
```

## Arguments

- graph:

  Graph object, the input graph.

- size:

  The size of the motif, currently size 3 and 4 are supported in
  directed graphs and sizes 3-6 in undirected graphs.

- ...:

  These dots are for future extensions and must be empty.

- cut_prob:

  Numeric vector giving the probabilities that the search graph is cut
  at a certain level. Its length should be the same as the size of the
  motif (the `size` argument). If `NULL`, the default, no cuts are made.

- sample_size:

  The number of vertices to use as a starting point for finding motifs.
  Only used if the `sample` argument is `NULL`. The default is
  `ceiling(vcount(graph) / 10)` .

- sample:

  Vertices to use as a starting point for finding motifs. Default:
  `NULL`.

## Value

A numeric scalar, an estimate for the total number of motifs in the
graph.

## Details

`sample_motifs()` estimates the total number of motifs of a given size
in a graph based on a sample.

## Related documentation in the C library

[`motifs_randesu_estimate()`](https://igraph.org/c/html/1.0.1/igraph-Motifs.html#igraph_motifs_randesu_estimate),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount)

## See also

[`isomorphism_class()`](https://r.igraph.org/reference/isomorphism_class.md)

Other graph motifs:
[`count_motifs()`](https://r.igraph.org/reference/count_motifs.md),
[`dyad_census()`](https://r.igraph.org/reference/dyad_census.md),
[`motifs()`](https://r.igraph.org/reference/motifs.md)

## Examples

``` r
g <- sample_pa(100, directed = TRUE)
motifs(g, 3)
#>  [1]  NA  NA 254  NA  96   0   0   0   0   0   0   0   0   0   0   0
count_motifs(g, 3)
#> [1] 350
sample_motifs(g, 3)
#> [1] 50
```
