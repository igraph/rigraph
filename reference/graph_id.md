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
#> [1] "1931e236-d6dc-4002-8625-9daea0f73f0d"
graph_id(V(g))
#> [1] "1931e236-d6dc-4002-8625-9daea0f73f0d"
graph_id(E(g))
#> [1] "1931e236-d6dc-4002-8625-9daea0f73f0d"

g2 <- g + 1
graph_id(g2)
#> [1] "d537d5d4-efd5-47f1-90e9-eb2bfd576dfc"
```
