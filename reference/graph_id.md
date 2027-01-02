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
#> [1] "2b40cb19-755c-44b6-9c45-46f9a32b4d37"
graph_id(V(g))
#> [1] "2b40cb19-755c-44b6-9c45-46f9a32b4d37"
graph_id(E(g))
#> [1] "2b40cb19-755c-44b6-9c45-46f9a32b4d37"

g2 <- g + 1
graph_id(g2)
#> [1] "4761839b-55aa-4cf5-9afc-9eb766087946"
```
