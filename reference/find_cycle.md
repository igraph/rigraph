# Finds a cycle in a graph, if there is one

**\[experimental\]**

This function returns a cycle of the graph, in terms of both its
vertices and edges. If the graph is acyclic, it returns empty vertex and
edge sequences.

Use [`is_acyclic()`](https://r.igraph.org/reference/is_acyclic.md) to
determine if a graph has cycles, without returning a specific cycle.

## Usage

``` r
find_cycle(graph, ..., mode = c("out", "in", "all", "total"))
```

## Arguments

- graph:

  The input graph.

- ...:

  These dots are for future extensions and must be empty.

- mode:

  Character constant specifying how to handle directed graphs. `out`
  follows edge directions, `in` follows edges in the reverse direction,
  and `all` ignores edge directions. Ignored in undirected graphs.

## Value

A list of integer vectors, each integer vector is a path from the source
vertex to one of the target vertices. A path is given by its vertex IDs.

## Related documentation in the C library

[`find_cycle()`](https://igraph.org/c/html/1.0.1/igraph-Cycles.html#igraph_find_cycle),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist)

## See also

Graph cycles:
[`feedback_arc_set()`](https://r.igraph.org/reference/feedback_arc_set.md),
[`feedback_vertex_set()`](https://r.igraph.org/reference/feedback_vertex_set.md),
[`girth()`](https://r.igraph.org/reference/girth.md),
[`has_eulerian_path()`](https://r.igraph.org/reference/has_eulerian_path.md),
[`is_acyclic()`](https://r.igraph.org/reference/is_acyclic.md),
[`is_dag()`](https://r.igraph.org/reference/is_dag.md),
[`simple_cycles()`](https://r.igraph.org/reference/simple_cycles.md)

## Examples

``` r

g <- make_lattice(c(3, 3))
find_cycle(g)
#> $vertices
#> ── <vertex sequence> 4/9 · from b967daa ────────────────────────────────────────
#> [1] 9 6 5 8
#> 
#> $edges
#> ── <edge sequence> 4/12 · from b967daa ─────────────────────────────────────────
#> [1] 8 ─ 9  6 ─ 9  5 ─ 6  5 ─ 8 
#> 

# Empty results are returned for acyclic graphs
find_cycle(sample_tree(5))
#> $vertices
#> ── <vertex sequence> 0/5 · from 7275959 ────────────────────────────────────────
#> 
#> $edges
#> ── <edge sequence> 0/4 · from 7275959 ──────────────────────────────────────────
#> 
```
