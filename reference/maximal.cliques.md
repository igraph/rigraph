# Functions to find cliques, i.e. complete subgraphs in a graph

**\[deprecated\]**

`maximal.cliques()` was renamed to
[`max_cliques()`](https://r.igraph.org/reference/cliques.md) to create a
more consistent API.

## Usage

``` r
maximal.cliques(graph, min = NULL, max = NULL, subset = NULL, file = NULL)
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

## Related documentation in the C library

[`maximal_cliques_callback()`](https://igraph.org/c/html/1.0.1/igraph-Cliques.html#igraph_maximal_cliques_callback),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount)
