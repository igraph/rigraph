# Decide if two graphs are identical

`identical_graphs()` compares igraph data structures, not graphs in the
mathematical sense. It is meant for programming purposes, e.g. in tests.
To check whether two graphs have the same vertices and edges, regardless
of the order in which they are stored, use
[`equal_graphs()`](https://r.igraph.org/reference/equal_graphs.md).

## Usage

``` r
identical_graphs(g1, g2, ..., attrs = TRUE)
```

## Arguments

- g1, g2:

  The two graphs

- ...:

  These dots are for future extensions and must be empty.

- attrs:

  Whether to compare the attributes of the graphs

## Value

Logical scalar

## Details

Two graphs are considered identical by this function if and only if they
are represented in exactly the same way in the internal R
representation. This means that the two graphs must have the same list
of vertices and edges, in exactly the same order, with same
directedness, and the two graphs must also have identical graph, vertex
and edge attributes.

This is similar to `identical` in the `base` package, but it ignores the
mutable piece of igraph objects; those might be different even if the
two graphs are identical.

Attribute comparison can be turned off with the `attrs` parameter if the
attributes of the two graphs are allowed to be different.

## See also

[`equal_graphs()`](https://r.igraph.org/reference/equal_graphs.md) to
ignore the order of vertices and edges,
[`isomorphic()`](https://r.igraph.org/reference/isomorphic.md) to ignore
vertex labels altogether.
