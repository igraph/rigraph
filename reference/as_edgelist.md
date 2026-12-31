# Convert a graph to an edge list

Sometimes it is useful to work with a standard representation of a
graph, like an edge list.

## Usage

``` r
as_edgelist(graph, ..., names = TRUE, flat = FALSE)
```

## Arguments

- graph:

  The graph to convert.

- ...:

  These dots are for future extensions and must be empty.

- names:

  Whether to return a character matrix containing vertex names (i.e. the
  `name` vertex attribute) if they exist or numeric vertex IDs.

- flat:

  Logical scalar. If `FALSE` (the default), the edges are returned as a
  two-column matrix with one row per edge. If `TRUE`, they are returned
  as a vector `c(from1, to1, from2, to2, ...)`, the form that
  [`make_graph()`](https://r.igraph.org/reference/make_graph.md) takes,
  without the cost of transposing the matrix.

## Value

If `flat = FALSE`, an `ecount(graph)` by 2 matrix. If `flat = TRUE`, a
vector of length `2 * ecount(graph)`. The entries are the values of the
`name` vertex attribute if `names = TRUE` and the graph has one,
otherwise numeric vertex IDs. A round trip through
[`make_graph()`](https://r.igraph.org/reference/make_graph.md) needs
character names or `names = FALSE`, because numeric names would be read
as vertex IDs.

## Details

`as_edgelist()` returns the list of edges in a graph.

## Related documentation in the C library

[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount)

## See also

[`graph_from_adjacency_matrix()`](https://r.igraph.org/reference/graph_from_adjacency_matrix.md),
[`read_graph()`](https://r.igraph.org/reference/read_graph.md),
[`make_graph()`](https://r.igraph.org/reference/make_graph.md)

Other conversion:
[`as.matrix.igraph()`](https://r.igraph.org/reference/as.matrix.igraph.md),
[`as_adj_list()`](https://r.igraph.org/reference/as_adj_list.md),
[`as_adjacency_matrix()`](https://r.igraph.org/reference/as_adjacency_matrix.md),
[`as_biadjacency_matrix()`](https://r.igraph.org/reference/as_biadjacency_matrix.md),
[`as_data_frame()`](https://r.igraph.org/reference/graph_from_data_frame.md),
[`as_directed()`](https://r.igraph.org/reference/as_directed.md),
[`as_graphnel()`](https://r.igraph.org/reference/as_graphnel.md),
[`as_long_data_frame()`](https://r.igraph.org/reference/as_long_data_frame.md),
[`graph_from_adj_list()`](https://r.igraph.org/reference/graph_from_adj_list.md),
[`graph_from_graphnel()`](https://r.igraph.org/reference/graph_from_graphnel.md)

## Examples

``` r

g <- sample_gnp(10, 2 / 10)
as_edgelist(g)
#>       [,1] [,2]
#>  [1,]    1    3
#>  [2,]    4    6
#>  [3,]    4    7
#>  [4,]    2    8
#>  [5,]    5    8
#>  [6,]    4    9
#>  [7,]    6    9
#>  [8,]    2   10
#>  [9,]    9   10

V(g)$name <- LETTERS[seq_len(gorder(g))]
as_edgelist(g)
#>       [,1] [,2]
#>  [1,] "A"  "C" 
#>  [2,] "D"  "F" 
#>  [3,] "D"  "G" 
#>  [4,] "B"  "H" 
#>  [5,] "E"  "H" 
#>  [6,] "D"  "I" 
#>  [7,] "F"  "I" 
#>  [8,] "B"  "J" 
#>  [9,] "I"  "J" 

# A flat vector of edges, as taken by make_graph()
g2 <- make_graph(c(1, 2, 2, 3, 3, 4), directed = TRUE)
edges <- as_edgelist(g2, flat = TRUE)
edges
#> [1] 1 2 2 3 3 4
identical_graphs(g2, make_graph(edges, directed = TRUE))
#> [1] TRUE
```
