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
#> [1] "43a97cc3-165e-4ae3-92e6-c4f259a7ee82"
graph_id(V(g))
#> [1] "43a97cc3-165e-4ae3-92e6-c4f259a7ee82"
graph_id(E(g))
#> [1] "43a97cc3-165e-4ae3-92e6-c4f259a7ee82"

g2 <- g + 1
graph_id(g2)
#> [1] "22d28d70-6995-4e72-8020-e57130abb22e"
```
