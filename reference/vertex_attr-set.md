# Set one or more vertex attributes

Set one or more vertex attributes

## Usage

``` r
vertex_attr(graph, name, vertices = NULL, index = deprecated()) <- value
```

## Arguments

- graph:

  The graph.

- name:

  The name of the vertex attribute to set. If missing, then `value` must
  be a named list, and its entries are set as vertex attributes.

- vertices:

  An optional vertex sequence to set the attributes of a subset of
  vertices. The default `NULL` selects all vertices.

- index:

  **\[deprecated\]** Use `vertices` instead.

- value:

  The new value of the attribute(s) for all (or `vertices`) vertices.

## Value

The graph, with the vertex attribute(s) added or set.

## See also

Vertex, edge and graph attributes:
[`delete_edge_attr()`](https://r.igraph.org/reference/delete_edge_attr.md),
[`delete_graph_attr()`](https://r.igraph.org/reference/delete_graph_attr.md),
[`delete_vertex_attr()`](https://r.igraph.org/reference/delete_vertex_attr.md),
[`edge_attr()`](https://r.igraph.org/reference/edge_attr.md),
[`edge_attr<-()`](https://r.igraph.org/reference/edge_attr-set.md),
[`edge_attr_names()`](https://r.igraph.org/reference/edge_attr_names.md),
[`graph_attr()`](https://r.igraph.org/reference/graph_attr.md),
[`graph_attr<-()`](https://r.igraph.org/reference/graph_attr-set.md),
[`graph_attr_names()`](https://r.igraph.org/reference/graph_attr_names.md),
[`igraph-attribute-combination`](https://r.igraph.org/reference/igraph-attribute-combination.md),
[`igraph-dollar`](https://r.igraph.org/reference/igraph-dollar.md),
[`igraph-vs-attributes`](https://r.igraph.org/reference/igraph-vs-attributes.md),
[`set_edge_attr()`](https://r.igraph.org/reference/set_edge_attr.md),
[`set_graph_attr()`](https://r.igraph.org/reference/set_graph_attr.md),
[`set_vertex_attr()`](https://r.igraph.org/reference/set_vertex_attr.md),
[`set_vertex_attrs()`](https://r.igraph.org/reference/set_vertex_attrs.md),
[`vertex_attr()`](https://r.igraph.org/reference/vertex_attr.md),
[`vertex_attr_names()`](https://r.igraph.org/reference/vertex_attr_names.md)

## Examples

``` r
g <- make_ring(10)
vertex_attr(g) <- list(
  name = LETTERS[1:10],
  color = rep("yellow", gorder(g))
)
vertex_attr(g, "label") <- V(g)$name
g
#> ── <igraph> Ring graph ────────────────────────────────────────────── cf6ad57 ──
#> ℹ undirected · named
#> ℹ 10 vertices · 10 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → graph:  name <chr>, mutual <lgl>, circular <lgl>
#> → vertex: name <chr>, color <chr>, label <chr>
#> 
#> ── Edges (vertex names) ────────────────────────────────────────────────────────
#>  [1] A ─ B  B ─ C  C ─ D  D ─ E  E ─ F  F ─ G  G ─ H  H ─ I  I ─ J  A ─ J 
plot(g)
```
