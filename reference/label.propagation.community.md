# Finding communities based on propagating labels

**\[deprecated\]**

`label.propagation.community()` was renamed to
[`cluster_label_prop()`](https://r.igraph.org/reference/cluster_label_prop.md)
to create a more consistent API.

## Usage

``` r
label.propagation.community(
  graph,
  weights = NULL,
  ...,
  mode = c("out", "in", "all"),
  initial = NULL,
  fixed = NULL
)
```

## Arguments

- graph:

  The input graph. Note that the algorithm was originally defined for
  undirected graphs. You are advised to set ‘mode’ to `all` if you pass
  a directed graph here to treat it as undirected.

- weights:

  The weights of the edges. It must be a positive numeric vector, `NULL`
  or `NA`. If it is `NULL` and the input graph has a ‘weight’ edge
  attribute, then that attribute will be used. If `NULL` and no such
  attribute is present, then the edges will have equal weights. Set this
  to `NA` if the graph was a ‘weight’ edge attribute, but you don't want
  to use it for community detection. A larger edge weight means a
  stronger connection for this function.

- ...:

  These dots are for future extensions and must be empty.

- mode:

  Logical, whether to consider edge directions for the label
  propagation, and if so, in which direction the labels should
  propagate. Ignored for undirected graphs. "all" means to ignore edge
  directions (even in directed graphs). "out" means to propagate labels
  along the natural direction of the edges. "in" means to propagate
  labels backwards (i.e. from head to tail).

- initial:

  The initial state. If `NULL`, every vertex will have a different label
  at the beginning. Otherwise it must be a vector with an entry for each
  vertex. Non-negative values denote different labels, negative entries
  denote vertices without labels.

- fixed:

  Logical vector denoting which labels are fixed. Of course this makes
  sense only if you provided an initial state, otherwise this element
  will be ignored. Also note that vertices without labels cannot be
  fixed.

## Related documentation in the C library

[`community_label_propagation()`](https://igraph.org/c/html/1.0.1/igraph-Community.html#igraph_community_label_propagation),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)
