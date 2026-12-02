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
#> [1] "1f9bcaf3-18b4-4866-8f0c-9cd580b31891"
graph_id(V(g))
#> [1] "1f9bcaf3-18b4-4866-8f0c-9cd580b31891"
graph_id(E(g))
#> [1] "1f9bcaf3-18b4-4866-8f0c-9cd580b31891"

g2 <- g + 1
graph_id(g2)
#> [1] "3e325a90-3445-46d9-8e2e-a5ea6beecb7f"
```
