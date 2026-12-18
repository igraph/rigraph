# Cliques, Cores and Cohesive Subgroups

``` r

library(igraph)
```

A **cohesive subgroup** is a set of vertices that are more tightly
connected to each other than to the rest of the network. Community
detection (see [Community
Detection](https://r.igraph.org/articles/community_detection.md)) looks
for such groups by optimizing a score over the whole graph. The methods
in this vignette take a different approach: they define precisely what
it means for a group to be cohesive and then find all groups that
satisfy the definition. The groups found this way can overlap, and not
every vertex needs to belong to one.

We use the karate club network throughout. It records the friendships
between 34 members of a university karate club.

``` r

karate <- make_graph("Zachary")
set.seed(42)
xy <- layout_with_fr(karate)
plot(karate, layout = xy, vertex.size = 10, vertex.label.cex = 0.8)
```

![](cohesive_subgroups_files/figure-html/graph-1.png)

## Cliques

A **clique** is a set of vertices in which every vertex is connected to
every other one. It is the strictest definition of a cohesive group. A
clique is **maximal** if no other vertex can be added to it, and
**largest** if no clique in the graph has more vertices.

[`clique_num()`](https://r.igraph.org/reference/cliques.md) returns the
size of the largest clique, and
[`largest_cliques()`](https://r.igraph.org/reference/cliques.md) returns
all cliques of that size:

``` r

clique_num(karate)
#> [1] 5
largest_cliques(karate)
#> [[1]]
#> ── <vertex sequence> 5/34 · from 19bef70 ───────────────────────────────────────
#> [1] 2 1 4 3 8
#> 
#> [[2]]
#> ── <vertex sequence> 5/34 · from 19bef70 ───────────────────────────────────────
#> [1]  2  1  4  3 14
```

[`max_cliques()`](https://r.igraph.org/reference/cliques.md) returns all
maximal cliques, optionally restricted to a range of sizes.
[`clique_size_counts()`](https://r.igraph.org/reference/cliques.md)
counts the cliques of each size:

``` r

cl <- max_cliques(karate, min = 4)
length(cl)
#> [1] 4
clique_size_counts(karate, maximal = TRUE)
#> [1]  0 11 21  2  2
```

Because cliques can overlap, many vertices belong to several of them.
Counting how many maximal cliques each vertex belongs to gives a simple
measure of how embedded it is in dense parts of the network:

``` r

table(unlist(lapply(max_cliques(karate, min = 3), as.integer)))
#> 
#>  1  2  3  4  5  6  7  8  9 11 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 
#> 11  5  4  3  2  3  3  1  3  2  1  1  1  1  1  1  1  1  1  1  1  2  1  1  1  1 
#> 29 30 31 32 33 34 
#>  1  2  1  3  9 11
```

In real networks, cliques are often too strict: a group in which a
single pair of members does not know each other is no longer a clique.
They can also be very numerous, and finding all of them takes
exponential time in the worst case. The definitions below are more
forgiving.

## k-cores

A **k-core** is a maximal subgraph in which every vertex has at least
`k` neighbors *within the subgraph*. The cores are nested: the 2-core is
contained in the 1-core, the 3-core in the 2-core, and so on. The
**coreness** of a vertex is the largest `k` for which it belongs to the
k-core.

``` r

core <- coreness(karate)
core
#>  [1] 4 4 4 4 3 3 3 4 4 2 3 1 2 4 2 2 2 2 2 3 2 2 2 3 3 3 2 3 3 3 4 3 4 4
table(core)
#> core
#>  1  2  3  4 
#>  1 11 12 10
```

Plotting the coreness reveals the dense center of the network and its
sparse periphery:

``` r

pal <- hcl.colors(max(core), "Viridis", rev = TRUE)
plot(
  karate,
  layout = xy,
  vertex.color = pal[core],
  vertex.label.color = ifelse(core >= 3, "white", "black"),
  vertex.size = 10,
  vertex.label.cex = 0.8
)
legend("topleft", legend = sort(unique(core)), fill = pal[sort(unique(core))], title = "coreness", bty = "n")
```

![](cohesive_subgroups_files/figure-html/plot_coreness-1.png)

To extract a k-core as a graph, select the vertices with a coreness of
at least `k`:

``` r

core4 <- induced_subgraph(karate, V(karate)[core >= 4])
core4
#> ── <igraph> Zachary ───────────────────────────────────────────────── 1d1df75 ──
#> ℹ undirected
#> ℹ 10 vertices · 25 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → graph:  name <chr>
#> 
#> ── Edges ───────────────────────────────────────────────────────────────────────
#>  [1] 1 ─ 2   1 ─ 3   2 ─ 3   1 ─ 4   2 ─ 4   3 ─ 4   1 ─ 5   2 ─ 5   3 ─ 5  
#> [10] 4 ─ 5   1 ─ 6   3 ─ 6   1 ─ 7   2 ─ 7   3 ─ 7   4 ─ 7   2 ─ 8   6 ─ 8  
#> [19] 3 ─ 9   6 ─ 9   8 ─ 9   6 ─ 10  7 ─ 10  8 ─ 10  9 ─ 10
```

k-cores are fast to compute, even for very large graphs, which makes
them a good first step to find the dense parts of a network. In directed
graphs, `mode` chooses whether in-degrees, out-degrees or both are
counted.

## Cohesive blocks

A group can also be defined as cohesive if it is hard to split. A set of
vertices is **k-cohesive** (or k-connected) if at least `k` vertices
have to be removed to disconnect it. A 1-cohesive group is a connected
component, a 2-cohesive group is a biconnected component, and so on.
This definition goes back to Moody and White (2003), who used it to
describe the nested structure of social groups.

[`cohesive_blocks()`](https://r.igraph.org/reference/cohesive_blocks.md)
finds the hierarchy of k-cohesive groups:

``` r

blocks <- cohesive_blocks(karate)
blocks
#> Cohesive block structure:
#> B-1         c 1, n 34
#> '- B-2      c 2, n 28   oooo...ooo ..oooo.ooo oooooooooo oooo 
#>    '- B-4   c 4, n  5   oooo...o.. .......... .......... .... 
#>    '- B-5   c 3, n  7   ooo.....o. .......... .......... o.oo 
#>    '- B-7   c 4, n  5   oooo...... ...o...... .......... .... 
#>    '- B-8   c 3, n 10   ..o....... .......... ...ooo.ooo .ooo 
#> '- B-3      c 2, n  6   o...ooo... o.....o... .......... .... 
#>    '- B-6   c 3, n  5   o...ooo... o......... .......... ....
```

Each line is a block: its ID, its cohesion, the number of vertices, and
an indication of which vertices it contains. The indentation shows how
the blocks are nested.
[`blocks()`](https://r.igraph.org/reference/cohesive_blocks.md),
[`cohesion()`](https://r.igraph.org/reference/vertex_connectivity.md)
and [`hierarchy()`](https://r.igraph.org/reference/cohesive_blocks.md)
return the blocks, their cohesion and their nesting separately, and
[`plot()`](https://rdrr.io/r/graphics/plot.default.html) draws the
blocks on top of the network:

``` r

cohesion(blocks)
#> [1] 1 2 2 4 3 3 4 3
plot(blocks, karate, layout = xy, vertex.size = 10, vertex.label.cex = 0.8)
```

![](cohesive_subgroups_files/figure-html/plot_blocks-1.png)

Computing cohesive blocks is much slower than computing k-cores, so use
it on small and medium-sized networks.
[`biconnected_components()`](https://r.igraph.org/reference/biconnected_components.md)
and
[`articulation_points()`](https://r.igraph.org/reference/articulation_points.md)
find the 2-cohesive groups, and the vertices that hold them together,
much more quickly.

## Motifs

Instead of looking for particular groups, you can also count how often
small patterns appear in a network. A **motif** is a small connected
subgraph that appears more often than you would expect by chance.

Two examples show why some patterns are common:

- In friendship networks, **triangles** are frequent because people tend
  to meet the friends of their friends, and some of these meetings turn
  into friendships. Sociologists call this triadic closure.
- In gene regulatory networks, the **feed-forward loop** is a classic
  motif: gene X regulates gene Y, and both X and Y regulate gene Z. It
  is thought to be common because it lets a cell respond to signals that
  persist and ignore brief fluctuations. Milo et al. (2002) found this
  and other motifs in networks from biology, ecology and engineering.

Motifs can thus hint at the processes that shaped a network.

[`motifs()`](https://r.igraph.org/reference/motifs.md) counts, for every
possible connected graph on 3 or 4 vertices, how many times it appears
as an induced subgraph. Each position in the result corresponds to one
isomorphism class, that is, one pattern. The classes are numbered from
zero, so position `i` holds the count of class `i - 1`, which you can
draw with
[`graph_from_isomorphism_class()`](https://r.igraph.org/reference/graph_from_isomorphism_class.md).
Patterns that are not connected are reported as `NA`.

``` r

motifs(karate, size = 3)
#> [1]  NA  NA 393  45
graph_from_isomorphism_class(size = 3, number = 2, directed = FALSE)
#> ── <igraph> ───────────────────────────────────────────────────────── c1f32ad ──
#> ℹ undirected
#> ℹ 3 vertices · 2 edges
#> 
#> ── Edges ───────────────────────────────────────────────────────────────────────
#> [1] 1 ─ 3  1 ─ 2
graph_from_isomorphism_class(size = 3, number = 3, directed = FALSE)
#> ── <igraph> ───────────────────────────────────────────────────────── de99e68 ──
#> ℹ undirected
#> ℹ 3 vertices · 3 edges
#> 
#> ── Edges ───────────────────────────────────────────────────────────────────────
#> [1] 2 ─ 3  1 ─ 3  1 ─ 2
```

For undirected graphs on three vertices, class 2 is an open path and
class 3 a triangle. These counts are the basis of the transitivity
measures in [Descriptive Statistics for
Graphs](https://r.igraph.org/articles/descriptives.md).

To decide whether a pattern is over-represented, compare its count with
the counts in random graphs that share some basic properties with the
observed one. A common choice is random graphs with the same degree
sequence:

``` r

observed <- motifs(karate, size = 4)

set.seed(1)
random <- replicate(100, {
  r <- sample_degseq(degree(karate), algorithm = "vl")
  motifs(r, size = 4)
})

connected <- !is.na(observed)
data.frame(
  class = which(connected) - 1,
  observed = observed[connected],
  random_mean = rowMeans(random[connected, ]),
  z = (observed[connected] - rowMeans(random[connected, ])) /
    apply(random[connected, ], 1, sd)
)
#>   class observed random_mean          z
#> 1     4     1098     1036.04  0.9178862
#> 2     6      681      954.29 -3.8020242
#> 3     7      452      527.76 -1.9988768
#> 4     8       36       42.14 -0.5176557
#> 5     9       85       87.42 -0.1650296
#> 6    10       11        6.34  1.3658228
```

The `z` column measures how many standard deviations the observed count
lies above (positive) or below (negative) the average of the random
graphs. Values far from zero point to patterns that the degree sequence
alone does not explain. One hundred random graphs are enough for a rough
picture; use more for a careful analysis.

For directed graphs,
[`triad_census()`](https://r.igraph.org/reference/triad_census.md)
counts all 16 patterns on three vertices, including disconnected ones.
It is described in [Descriptive Statistics for
Graphs](https://r.igraph.org/articles/descriptives.md).

## Choosing a method

| Method | Groups can overlap | Every vertex assigned | Scales to large graphs |
|----|----|----|----|
| Cliques ([`max_cliques()`](https://r.igraph.org/reference/cliques.md)) | yes | no | depends on density |
| k-cores ([`coreness()`](https://r.igraph.org/reference/coreness.md)) | nested | yes | yes |
| Cohesive blocks ([`cohesive_blocks()`](https://r.igraph.org/reference/cohesive_blocks.md)) | nested | yes | no |
| Community detection (`cluster_*()`) | no | yes | yes |

## References

Milo, R., Shen-Orr, S., Itzkovitz, S., Kashtan, N., Chklovskii, D., &
Alon, U. (2002). Network motifs: Simple building blocks of complex
networks. *Science*, 298(5594), 824–827.
<https://doi.org/10.1126/science.298.5594.824>

Moody, J., & White, D. R. (2003). Structural cohesion and embeddedness:
A hierarchical concept of social groups. *American Sociological Review*,
68(1), 103–127.

Seidman, S. B. (1983). Network structure and minimum degree. *Social
Networks*, 5(3), 269–287.
