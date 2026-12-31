# The Page Rank algorithm

**\[deprecated\]**

`page.rank()` was renamed to
[`page_rank()`](https://r.igraph.org/reference/page_rank.md) to create a
more consistent API.

## Usage

``` r
page.rank(
  graph,
  algo = c("prpack", "arpack"),
  vids = V(graph),
  directed = TRUE,
  damping = 0.85,
  personalized = NULL,
  weights = NULL,
  options = NULL
)
```

## Arguments

- graph:

  The graph object.

- algo:

  **\[deprecated\]** Use `algorithm` in
  [`page_rank()`](https://r.igraph.org/reference/page_rank.md) instead.

- vids:

  **\[deprecated\]** Use `vertices` in
  [`page_rank()`](https://r.igraph.org/reference/page_rank.md) instead.

- directed:

  Logical, if true directed paths will be considered for directed
  graphs. It is ignored for undirected graphs.

- damping:

  The damping factor (‘d’ in the original paper).

- personalized:

  Optional vector giving a probability distribution to calculate
  personalized PageRank. For personalized PageRank, the probability of
  jumping to a node when abandoning the random walk is not uniform, but
  it is given by this vector. The vector should contains an entry for
  each vertex and it will be rescaled to sum up to one.

- weights:

  A numerical vector or `NULL`. This argument can be used to give edge
  weights for calculating the weighted PageRank of vertices. If this is
  `NULL` and the graph has a `weight` edge attribute then that is used.
  If `weights` is a numerical vector then it used, even if the graph has
  a `weights` edge attribute. If this is `NA`, then no edge weights are
  used (even if the graph has a `weight` edge attribute. This function
  interprets edge weights as connection strengths. In the random surfer
  model, an edge with a larger weight is more likely to be selected by
  the surfer. See
  [`is_weighted()`](https://r.igraph.org/reference/is_weighted.md) for
  how igraph functions use `weights`.

- options:

  A named list, to override some ARPACK options. See
  [`arpack()`](https://r.igraph.org/reference/arpack.md) for details.
  This argument is ignored if the PRPACK implementation is used.

## Related documentation in the C library

[`personalized_pagerank()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_personalized_pagerank),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)
