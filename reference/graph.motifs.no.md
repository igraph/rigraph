# Graph motifs

**\[deprecated\]**

`graph.motifs.no()` was renamed to
[`count_motifs()`](https://r.igraph.org/reference/count_motifs.md) to
create a more consistent API.

## Usage

``` r
graph.motifs.no(graph, size = 3, cut.prob = rep(0, size))
```

## Arguments

- graph:

  Graph object, the input graph.

- size:

  The size of the motif.

## Related documentation in the C library

[`motifs_randesu_no()`](https://igraph.org/c/html/0.10.17/igraph-Motifs.html#igraph_motifs_randesu_no)
