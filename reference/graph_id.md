# Get the ID of a graph

Graph IDs are used to check that a vertex or edge sequence belongs to a
graph. If you create a new graph by changing the structure of a graph,
the new graph will have a new ID. Changing the attributes will not
change the ID.

## Usage

``` r
graph_id(x, ...)
```

## Arguments

- x:

  A graph or a vertex sequence or an edge sequence.

- ...:

  Not used currently.

## Value

The ID of the graph, a character scalar. For vertex and edge sequences
the ID of the graph they were created from.

## Examples

``` r
g <- make_ring(10)
graph_id(g)
#> [1] "6be4aa24-a9ec-4184-a004-51aef838c76c"
graph_id(V(g))
#> [1] "6be4aa24-a9ec-4184-a004-51aef838c76c"
graph_id(E(g))
#> [1] "6be4aa24-a9ec-4184-a004-51aef838c76c"

g2 <- g + 1
graph_id(g2)
#> [1] "2f1c5aa5-d327-4997-a242-ec10c983bb1e"
```
