# From incidence matrix

**\[deprecated\]**

`graph_from_incidence_matrix()` was renamed to
[`graph_from_biadjacency_matrix()`](https://r.igraph.org/reference/graph_from_biadjacency_matrix.md)
to create a more consistent API.

## Usage

``` r
graph_from_incidence_matrix(...)
```

## Arguments

- ...:

  These dots are for future extensions and must be empty.

## Details

Some authors refer to the bipartite adjacency matrix as the "bipartite
incidence matrix". igraph 1.6.0 and later does not use this naming to
avoid confusion with the edge-vertex incidence matrix.

## Related documentation in the C library

[`biadjacency()`](https://igraph.org/c/html/1.0.1/igraph-Bipartite.html#igraph_biadjacency),
[`add_edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_add_edges),
[`create()`](https://igraph.org/c/html/1.0.1/igraph-Generators.html#igraph_create),
[`empty()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_empty),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`famous()`](https://igraph.org/c/html/1.0.1/igraph-Generators.html#igraph_famous),
[`simplify()`](https://igraph.org/c/html/1.0.1/igraph-Operators.html#igraph_simplify),
[`is_simple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_is_simple),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)
