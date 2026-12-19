# Community Detection

``` r

library(igraph)
```

Many networks consist of groups of vertices that are densely connected
among themselves and only loosely connected to the rest of the network.
Such groups are called **communities** or clusters. Finding them helps
to understand how a network is organized, for example to identify groups
of friends in a social network or functional modules in a network of
proteins.

The network below was generated to have five communities of 20 vertices
each. The colors show the true communities, and the goal of community
detection is to recover them from the structure alone.

``` r

set.seed(1234)
g <- sample_islands(
  n_islands = 5,
  islands_size = 20,
  islands_pin = 0.9,
  n_inter = 5
)
g <- simplify(g)
V(g)$color <- rep(c("red", "green", "blue", "yellow", "purple"), each = 20)
plot(g, vertex.label = NA, vertex.size = 5)
```

![](community_detection_files/figure-html/example_graph-1.png)

## Algorithms

igraph implements many community detection algorithms. All of them are
available as functions whose names start with `cluster_`:

| Function | Approach |
|----|----|
| [`cluster_louvain()`](https://r.igraph.org/reference/cluster_louvain.md) | greedy modularity optimization on several levels |
| [`cluster_leiden()`](https://r.igraph.org/reference/cluster_leiden.md) | improved version of Louvain; optimizes modularity or the Constant Potts Model |
| [`cluster_fast_greedy()`](https://r.igraph.org/reference/cluster_fast_greedy.md) | greedy, agglomerative modularity optimization |
| [`cluster_leading_eigen()`](https://r.igraph.org/reference/cluster_leading_eigen.md) | modularity optimization via eigenvectors of the modularity matrix |
| [`cluster_spinglass()`](https://r.igraph.org/reference/cluster_spinglass.md) | modularity optimization via simulated annealing |
| [`cluster_optimal()`](https://r.igraph.org/reference/cluster_optimal.md) | exact modularity maximization (only for small graphs) |
| [`cluster_walktrap()`](https://r.igraph.org/reference/cluster_walktrap.md) | short random walks tend to stay within communities |
| [`cluster_infomap()`](https://r.igraph.org/reference/cluster_infomap.md) | minimizes the description length of a random walk |
| [`cluster_edge_betweenness()`](https://r.igraph.org/reference/cluster_edge_betweenness.md) | repeatedly removes the edge with the highest betweenness |
| [`cluster_label_prop()`](https://r.igraph.org/reference/cluster_label_prop.md) | vertices adopt the most common label among their neighbors |
| [`cluster_fluid_communities()`](https://r.igraph.org/reference/cluster_fluid_communities.md) | communities expand and compete like fluids |

A few terms in this table deserve a short explanation:

- A **greedy** algorithm always takes the step that improves its score
  the most at that moment and never undoes a step. This makes it fast,
  but it can miss the best overall solution.
- An **agglomerative** algorithm starts with every vertex in its own
  community and repeatedly merges two communities. A **divisive**
  algorithm, such as
  [`cluster_edge_betweenness()`](https://r.igraph.org/reference/cluster_edge_betweenness.md),
  goes the other way and splits the graph step by step. Both produce a
  hierarchy of nested communities, which you can cut at any level with
  [`cut_at()`](https://r.igraph.org/reference/communities.md).
- **Simulated annealing** makes random changes and sometimes accepts
  changes that make the score worse, to avoid getting stuck. It often
  finds good solutions but is slow.
- Methods based on **random walks** use the fact that a walker who moves
  along randomly chosen edges tends to stay inside a community for a
  long time before leaving it.

Most of these algorithms are based on **modularity**. Modularity
compares the number of edges within communities to the number expected
if edges were placed at random while keeping the degrees of all
vertices. It is positive if there are more edges within communities than
expected, and higher values indicate a stronger community structure.
Modularity is widely used in sociology, biology and many other fields,
but it has some pitfalls, which are discussed below.

## The workflow

All community detection functions return an object of class
`communities`, and all such objects are used the same way, no matter
which algorithm created them. We illustrate this with the karate club
network. It records the friendships between 34 members of a university
karate club that later split into two groups.

``` r

karate <- make_graph("Zachary")
set.seed(42)
clu <- cluster_louvain(karate)
clu
#> IGRAPH clustering multi level, groups: 4, mod: 0.42
#> + groups:
#>   $`1`
#>    [1]  1  2  3  4  8 10 12 13 14 18 20 22
#>   
#>   $`2`
#>   [1]  5  6  7 11 17
#>   
#>   $`3`
#>    [1]  9 15 16 19 21 23 27 30 31 33 34
#>   
#>   $`4`
#>   + ... omitted several groups/vertices
```

[`membership()`](https://r.igraph.org/reference/communities.md) returns
the community of each vertex,
[`communities()`](https://r.igraph.org/reference/communities.md) the
vertices of each community, and
[`sizes()`](https://r.igraph.org/reference/communities.md) the number of
vertices per community:

``` r

membership(clu)
#>  [1] 1 1 1 1 2 2 2 1 3 1 2 1 1 1 3 3 2 1 3 1 3 1 3 4 4 4 3 4 4 3 3 4 3 3
communities(clu)
#> $`1`
#>  [1]  1  2  3  4  8 10 12 13 14 18 20 22
#> 
#> $`2`
#> [1]  5  6  7 11 17
#> 
#> $`3`
#>  [1]  9 15 16 19 21 23 27 30 31 33 34
#> 
#> $`4`
#> [1] 24 25 26 28 29 32
sizes(clu)
#> Community sizes
#>  1  2  3  4 
#> 12  5 11  6
```

[`modularity()`](https://r.igraph.org/reference/modularity.igraph.md)
returns the modularity of the result, and
[`crossing()`](https://r.igraph.org/reference/communities.md) tells, for
each edge, whether it runs between two communities:

``` r

modularity(clu)
#> [1] 0.4188034
which(crossing(clu, karate))
#>  [1]  4  5  6  8  9 16 24 27 28 29 31 45 46 53 60 61 62 69 71 76 77
```

Plotting a `communities` object together with its graph colors the
vertices by community and highlights the groups:

``` r

set.seed(42)
plot(clu, karate)
```

![](community_detection_files/figure-html/plot_communities-1.png)

### How does this compare to the real split?

The karate club network is a popular example because we know what
happened next. After a conflict between the instructor (vertex 1) and
the club’s administrator (vertex 34), the club split into two factions.
The igraphdata package contains the same network with a `Faction` vertex
attribute that records which side each member joined. The vertices are
in the same order as in `make_graph("Zachary")`, so we can compare the
factions with the communities directly:

``` r

igraphdata_env <- new.env()
data("karate", package = "igraphdata", envir = igraphdata_env)
faction <- V(igraphdata_env$karate)$Faction
#> This graph was created by an old(er) igraph version.
#> ℹ Call `upgrade_graph()` on it to use with the current igraph version.
#> For now we convert it on the fly...
table(community = membership(clu), faction = faction)
#>          faction
#> community  1  2
#>         1 11  1
#>         2  5  0
#>         3  0 11
#>         4  0  6
```

Louvain finds four communities instead of two. Three of them lie
entirely within one faction, and the fourth contains a single member of
the other faction (vertex 10). In other words, the algorithm finds
smaller groups within the factions, which is not wrong: it simply
answers a different question than “which two groups will the club split
into?”.

If you are looking for exactly two groups, you can ask for them.
[`cluster_leading_eigen()`](https://r.igraph.org/reference/cluster_leading_eigen.md)
splits the graph step by step, and with `steps = 1` it stops after the
first split:

``` r

two <- cluster_leading_eigen(karate, steps = 1)
table(community = membership(two), faction = faction)
#>          faction
#> community  1  2
#>         1 16  0
#>         2  0 18
```

This split, computed from the friendships alone, matches the two
factions exactly.

## Comparing algorithms

Different algorithms can give different results on the same graph. One
way to compare them is by the modularity of their results:

``` r

set.seed(42)
results <- list(
  infomap = cluster_infomap(karate),
  leading_eigen = cluster_leading_eigen(karate),
  louvain = cluster_louvain(karate),
  spinglass = cluster_spinglass(karate),
  walktrap = cluster_walktrap(karate)
)
sapply(results, modularity)
#>       infomap leading_eigen       louvain     spinglass      walktrap 
#>     0.4020381     0.3934089     0.4151052     0.4197896     0.3532216
sapply(results, length)
#>       infomap leading_eigen       louvain     spinglass      walktrap 
#>             3             4             4             4             5
```

The algorithms based on modularity optimization usually reach the
highest scores, since this is the quantity they maximize. Several
algorithms, including Louvain, Leiden, spinglass and infomap, involve
randomness, so their results can change between runs. Use
[`set.seed()`](https://rdrr.io/r/base/Random.html) to make your results
reproducible, and consider running an algorithm several times to see how
stable its result is.

[`compare()`](https://r.igraph.org/reference/compare.md) measures how
similar two clusterings are, for example with the normalized mutual
information (`"nmi"`), which is 1 for identical clusterings:

``` r

compare(results$louvain, results$walktrap, measure = "nmi")
#> [1] 0.6795085
```

## The resolution limit

Modularity maximization is one of the most popular approaches to
community detection, but it has a known weakness: the **resolution
limit**. In large graphs, modularity can be higher if small communities
are merged, even if those communities are clearly separated. The classic
example is a ring of cliques: small complete graphs connected in a
circle by single edges.

The graph below consists of 50 cliques of size 5.

![](community_detection_files/figure-html/plot_K50-1.png)

Any reasonable method should find one community per clique. The Louvain
algorithm, however, merges neighboring cliques:

``` r

set.seed(42)
clu_louvain <- cluster_louvain(K50)
length(clu_louvain)
#> [1] 21
table(sizes(clu_louvain))
#> 
#> 10 15 
#> 13  8
```

Instead of 50 communities of size 5, it finds fewer, larger communities.

The Leiden algorithm avoids this problem when it uses the **Constant
Potts Model** (CPM) instead of modularity, which is its default. CPM
does not compare the graph to a random baseline. Instead, the
`resolution` parameter acts as a density threshold: a group is worth
keeping together if its internal edge density is above the resolution.

``` r

set.seed(42)
clu_leiden <- cluster_leiden(
  K50,
  objective_function = "CPM",
  resolution = 0.5
)
length(clu_leiden)
#> [1] 50
table(sizes(clu_leiden))
#> 
#>  5 
#> 50
```

With a resolution of 0.5, Leiden finds exactly the 50 cliques.

### Choosing the resolution

A higher resolution leads to smaller, denser communities, and a lower
resolution to larger, sparser ones. There is no single correct value; it
depends on the graph and on what kind of groups you are looking for.
Since the resolution of CPM is a density threshold, the density of the
whole graph is a natural reference point: communities should be denser
than the graph as a whole.

``` r

edge_density(K50)
#> [1] 0.01767068
```

A practical approach is to try a range of values and look at how the
number and size of the communities change:

``` r

set.seed(42)
resolutions <- c(0.01, 0.05, 0.1, 0.5, 0.9)
sapply(resolutions, function(r) {
  length(cluster_leiden(K50, objective_function = "CPM", resolution = r))
})
#> [1] 22 50 50 50 50
```

Ranges of resolutions in which the result stays stable point to
meaningful community structure. Here, every resolution from 0.05 to 0.9
gives the same 50 communities. This is similar in spirit to looking for
the “elbow” in a scree plot in principal component analysis: there is no
formal rule, and you look at how the result changes as you vary a
parameter. The difference is that here you look for a plateau, a range
in which the result does not change, rather than a bend.

Leiden can also optimize modularity
(`objective_function = "modularity"`). In that case, the `resolution`
parameter scales the random baseline of modularity, and a value of 1
gives standard modularity.

## Beyond communities

Community detection assigns each vertex to exactly one group. If you are
looking for groups that can overlap, or for groups that satisfy a
precise definition of cohesion, such as cliques or k-cores, see
[Cliques, Cores and Cohesive
Subgroups](https://r.igraph.org/articles/cohesive_subgroups.md).

## Further reading

- Fortunato, S., & Hric, D. (2016). Community detection in networks: A
  user guide. *Physics Reports*, 659, 1–44.
  <https://doi.org/10.1016/j.physrep.2016.09.002>. An accessible
  overview of methods, pitfalls and how to evaluate results.
- Fortunato, S., & Barthélemy, M. (2007). Resolution limit in community
  detection. *Proceedings of the National Academy of Sciences*, 104(1),
  36–41. <https://doi.org/10.1073/pnas.0605965104>. The paper that
  describes the resolution limit of modularity.
- Traag, V. A., Waltman, L., & van Eck, N. J. (2019). From Louvain to
  Leiden: guaranteeing well-connected communities. *Scientific Reports*,
  9, 5233. <https://doi.org/10.1038/s41598-019-41695-z>. Introduces the
  Leiden algorithm and explains the problems of Louvain that it fixes.
