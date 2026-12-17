# Centrality

``` r

library(igraph)
```

Centrality measures assign a score to each vertex that reflects how
important it is in the network. What “important” means depends on the
question: a person with many friends, a protein that many pathways run
through, or a web page that other important pages link to. Each of these
ideas leads to a different centrality measure, and igraph implements the
most common ones:

| Measure | Function | A vertex is central if it … | Example |
|----|----|----|----|
| Degree | [`degree()`](https://r.igraph.org/reference/degree.md) | has many neighbors | the person with the most friends |
| Strength | [`strength()`](https://r.igraph.org/reference/strength.md) | has many or heavy edges | the person who exchanges the most messages |
| Betweenness | [`betweenness()`](https://r.igraph.org/reference/betweenness.md) | lies on many shortest paths between other vertices | a broker who connects two departments |
| Closeness | [`closeness()`](https://r.igraph.org/reference/closeness.md), [`harmonic_centrality()`](https://r.igraph.org/reference/harmonic_centrality.md) | is close to all other vertices | the person who can spread news to everyone fastest |
| Eigenvector | [`eigen_centrality()`](https://r.igraph.org/reference/eigen_centrality.md) | has central neighbors | a person whose friends are popular themselves |
| Subgraph | [`subgraph_centrality()`](https://r.igraph.org/reference/subgraph_centrality.md) | takes part in many closed walks | a member of a tight-knit group |
| PageRank | [`page_rank()`](https://r.igraph.org/reference/page_rank.md) | is pointed to by central vertices | a web page that many important pages link to |
| Hubs and authorities | [`hits_scores()`](https://r.igraph.org/reference/hits_scores.md) | points to good authorities (hub) or is pointed to by good hubs (authority) | a list of recommended links (hub) and the pages it recommends (authority) |
| Alpha and power centrality | [`alpha_centrality()`](https://r.igraph.org/reference/alpha_centrality.md), [`power_centrality()`](https://r.igraph.org/reference/power_centrality.md) | variants of eigenvector centrality | a person whose status depends on the status of their contacts |

## Undirected graphs

We use the following small, made-up friendship network to illustrate the
measures for undirected graphs.

``` r

g <- graph_from_literal(
  Amir - Kai, Bea - Dina, Carl - Emil:Kai, Dina - Hugo, Emil - Iris:Kai,
  Fiona - Gabe:Hugo:Jonas:Kai, Gabe - Iris:Jonas:Kai, Hugo - Iris:Jonas, Iris - Jonas
)
set.seed(42)
plot(
  g,
  layout = layout_with_kk(g),
  vertex.size = 30,
  vertex.color = "lightblue",
  vertex.label.color = "black",
  vertex.label.cex = 0.8
)
```

![](centrality_files/figure-html/graph-1.png)

### Degree

The **degree** of a vertex is the number of edges incident to it. In a
graph without multiple edges, this is the number of its neighbors.

Before you look at the result, use the plot to guess who has the most
friends.

Show the result

``` r

degree(g)
#>  Amir   Kai   Bea  Dina  Carl  Emil  Hugo  Iris Fiona  Gabe Jonas 
#>     1     5     1     2     2     3     4     4     4     4     4
```

Kai has the most friends, five. Five other people follow closely with
four friends each.

### Betweenness

**Betweenness** measures how often a vertex lies on the shortest paths
between other vertices. For each pair of other vertices, it adds the
fraction of shortest paths between them that pass through the vertex.
Vertices with a high betweenness act as bridges or brokers: removing
them makes many other vertices harder to reach.

Again, try to guess first: who lies on the most shortest paths?

Show the result

``` r

betweenness(g)
#>      Amir       Kai       Bea      Dina      Carl      Emil      Hugo      Iris 
#>  0.000000 14.666667  0.000000  9.000000  0.000000  3.833333 16.333333  7.333333 
#>     Fiona      Gabe     Jonas 
#>  9.833333  2.666667  1.333333
```

Hugo has the highest betweenness, ahead of Kai, although Kai has more
friends. Every shortest path from Dina and Bea to the rest of the
network runs through Hugo. Amir, Bea and Carl have a betweenness of
zero: no shortest path between two other people runs through them.

### Closeness

**Closeness** is the inverse of the sum of the distances from a vertex
to all other vertices. A vertex with a high closeness can reach the
others in few steps. With `normalized = TRUE`, it is the inverse of the
average distance instead.

``` r

closeness(g)
#>       Amir        Kai        Bea       Dina       Carl       Emil       Hugo 
#> 0.03703704 0.05555556 0.02941176 0.04000000 0.04000000 0.05000000 0.05555556 
#>       Iris      Fiona       Gabe      Jonas 
#> 0.05555556 0.05882353 0.05263158 0.05263158
```

Closeness is only well defined if all vertices can reach each other.
**Harmonic centrality** sums the inverse distances instead, so
unreachable vertices simply contribute zero. This makes it a good choice
for graphs that are not connected.

``` r

harmonic_centrality(g)
#>     Amir      Kai      Bea     Dina     Carl     Emil     Hugo     Iris 
#> 4.450000 7.083333 3.650000 5.000000 5.116667 6.083333 6.666667 6.666667 
#>    Fiona     Gabe    Jonas 
#> 6.833333 6.583333 6.500000
```

Distances and shortest paths are described in more detail in [Paths,
Distances and Flows](https://r.igraph.org/articles/paths.md).

### Eigenvector centrality

**Eigenvector centrality** takes into account not only how many
neighbors a vertex has, but also how central those neighbors are. A
vertex connected to a few very central vertices can score higher than a
vertex connected to many peripheral ones. The scores are scaled so that
the largest one is 1.

``` r

eigen_centrality(g)$vector
#>      Amir       Kai       Bea      Dina      Carl      Emil      Hugo      Iris 
#> 0.2259630 0.8450304 0.0645825 0.2415182 0.3786244 0.5709057 0.8386195 0.9113529 
#>     Fiona      Gabe     Jonas 
#> 0.9846544 1.0000000 0.9986474
```

Gabe, Jonas and Fiona score highest, not Kai. They each have four
friends, but those friends are themselves well connected, in the dense
group around Fiona, Gabe, Hugo, Iris and Jonas. Two of Kai’s five
friends, Amir and Carl, are at the edge of the network, which lowers his
score. Amir has only one friend, but because that friend is Kai, he
scores higher than Bea, whose only friend is Dina.

### Subgraph centrality

**Subgraph centrality** counts the closed walks that start and end at a
vertex, giving less weight to longer walks. Vertices that belong to many
small, dense groups such as triangles get a high score.

``` r

subgraph_centrality(g)
#>     Amir      Kai      Bea     Dina     Carl     Emil     Hugo     Iris 
#> 1.825100 7.389559 1.595400 2.423091 3.148571 4.387127 6.672783 7.032672 
#>    Fiona     Gabe    Jonas 
#> 7.807257 7.939410 8.242124
```

Jonas scores highest: he is part of four triangles, more than anyone
else, as
[`count_triangles()`](https://r.igraph.org/reference/count_triangles.md)
shows. Hugo has as many friends as Jonas, but scores lower, because his
friend Dina knows none of his other friends.

``` r

setNames(count_triangles(g), V(g)$name)
#>  Amir   Kai   Bea  Dina  Carl  Emil  Hugo  Iris Fiona  Gabe Jonas 
#>     0     2     0     0     1     1     2     2     3     3     4
```

### Comparing measures

The measures capture different ideas, so they need not agree. Putting
them side by side shows which vertices are central in which sense:

``` r

data.frame(
  degree = degree(g),
  betweenness = round(betweenness(g), 1),
  closeness = round(closeness(g), 3),
  eigenvector = round(eigen_centrality(g)$vector, 3)
)
#>       degree betweenness closeness eigenvector
#> Amir       1         0.0     0.037       0.226
#> Kai        5        14.7     0.056       0.845
#> Bea        1         0.0     0.029       0.065
#> Dina       2         9.0     0.040       0.242
#> Carl       2         0.0     0.040       0.379
#> Emil       3         3.8     0.050       0.571
#> Hugo       4        16.3     0.056       0.839
#> Iris       4         7.3     0.056       0.911
#> Fiona      4         9.8     0.059       0.985
#> Gabe       4         2.7     0.053       1.000
#> Jonas      4         1.3     0.053       0.999
```

No single person is the most central by every measure. Kai has the most
friends, Hugo is the most important broker, Fiona is closest to everyone
else, and Gabe is best connected to other well-connected people. Hugo
illustrates why the choice matters: by degree he is one of five people
with four friends, but without him, Dina and Bea would be cut off from
the rest of the network. At the other end, Amir, Bea and Carl are
peripheral by every measure.

## Weighted graphs

Many centrality functions take edge weights into account. If the graph
has an edge attribute called `weight`, it is used automatically. The
weighted version of degree is called **strength**: the sum of the
weights of the edges incident to a vertex.

``` r

gw <- make_full_graph(5)
E(gw)$weight <- 1:10
strength(gw)
#> [1] 10 19 24 27 30
```

> ⚠️ **Different functions interpret weights differently.**
>
> - For **path-based** measures such as betweenness and closeness,
>   weights are **costs** or distances. A heavy edge is a long edge, and
>   shortest paths avoid it.
> - For **eigenvector-based** measures such as
>   [`eigen_centrality()`](https://r.igraph.org/reference/eigen_centrality.md)
>   and [`page_rank()`](https://r.igraph.org/reference/page_rank.md),
>   weights express **strength** of a connection. A heavy edge
>   contributes more to the score.

If your weights measure the strength of a tie, for example the number of
messages exchanged, you can use them as they are for eigenvector
centrality, but you need to turn them into distances for betweenness and
closeness. A common way is to take their inverse. Use the `weights`
argument to supply the transformed weights, or `weights = NA` to ignore
the weights altogether:

``` r

# Uses the weight attribute as costs
betweenness(gw)
#> [1] 6 0 0 0 0

# Treats larger weights as stronger, thus shorter, ties
betweenness(gw, weights = 1 / E(gw)$weight)
#> [1] 0 0 0 0 2

# Ignores the weights
betweenness(gw, weights = NA)
#> [1] 0 0 0 0 0
```

``` r

eigen_centrality(gw)$vector
#> [1] 0.3886102 0.7274520 0.8750654 0.9413260 1.0000000
eigen_centrality(gw, weights = NA)$vector
#> [1] 1 1 1 1 1
```

Before you compute a weighted centrality, check what your weights
represent and how the function interprets them.

## Directed graphs

In a directed graph, a vertex can be central because of its incoming
edges, its outgoing edges, or both.

``` r

gd <- graph_from_literal(A -+ B -+ C -+ D, A -+ C, B -+ D, E -+ C)
set.seed(42)
plot(gd, vertex.size = 20, edge.arrow.size = 0.5)
```

![](centrality_files/figure-html/graph_directed-1.png)

Degree and closeness have a `mode` argument that selects the direction.
**In-degree** counts incoming edges and **out-degree** outgoing ones.
In-closeness measures how easily a vertex can be reached, out-closeness
how easily it reaches the others.

``` r

degree(gd, mode = "in")
#> A B C D E 
#> 0 1 3 2 0
degree(gd, mode = "out")
#> A B C D E 
#> 2 2 1 0 1
closeness(gd, mode = "in")
#>         A         B         C         D         E 
#>       NaN 1.0000000 0.3333333 0.1666667       NaN
closeness(gd, mode = "out")
#>         A         B         C         D         E 
#> 0.2500000 0.5000000 1.0000000       NaN 0.3333333
```

Closeness is `NaN` for vertices that cannot reach any other vertex in
the chosen direction: `D` has no outgoing edges, and `A` and `E` have no
incoming ones. For the other vertices, closeness only takes the
reachable vertices into account. Note the difference to
[`distances()`](https://r.igraph.org/reference/distances.md), which
reports `Inf` for a pair of vertices without a path between them.
Closeness skips such pairs instead of treating them as infinitely far
away.

Betweenness has no `mode` argument. Instead, `directed` controls whether
paths have to follow the edge directions (the default) or not:

``` r

betweenness(gd)
#>   A   B   C   D   E 
#> 0.0 0.5 1.5 0.0 0.0
betweenness(gd, directed = FALSE)
#>   A   B   C   D   E 
#> 0.0 0.5 3.5 0.0 0.0
```

### PageRank, hubs and authorities

Some measures were designed with directed graphs, and the web in
particular, in mind. As an example, we use a simplified, made-up version
of the links between the pages of a package website such as this one.
Each edge is a link in the text of a page; the navigation bar, which
links every page to the main sections, is left out.

``` r

links <- data.frame(
  from = c(
    "Home", "Home", "Home",
    "Get started", "Get started", "Get started", "Get started",
    "Centrality", "Centrality", "Paths", "Paths",
    "Communities", "Communities", "News", "Reference"
  ),
  to = c(
    "Get started", "Reference", "News",
    "Reference", "Centrality", "Paths", "Communities",
    "Paths", "Reference", "Centrality", "Reference",
    "Centrality", "Reference", "Reference", "Home"
  )
)
site <- graph_from_data_frame(links)
set.seed(42)
plot(
  site,
  layout = layout_with_kk(site),
  vertex.shape = "rectangle",
  vertex.size = 60,
  vertex.size2 = 15,
  vertex.color = "lightyellow",
  vertex.label.color = "black",
  vertex.label.cex = 0.8,
  edge.arrow.size = 0.4
)
```

![](centrality_files/figure-html/site-1.png)

**PageRank** is a variant of eigenvector centrality: a vertex is
important if important vertices point to it. It was developed by the
founders of Google to rank web pages. Think of a reader who clicks on
links at random: PageRank is the fraction of time they spend on each
page in the long run.

``` r

round(page_rank(site)$vector, 3)
#>        Home Get started  Centrality       Paths Communities        News 
#>       0.277       0.100       0.096       0.084       0.043       0.100 
#>   Reference 
#>       0.301
```

Reference ranks highest, because almost every other page links to it.
Home comes second, although only one page links to it: that page is
Reference, which passes on all of its importance to Home, its only link.
This is the key difference to in-degree: a link from an important page
counts more than a link from a minor one.

**Hubs and authorities**, also known as HITS, gives each vertex two
scores. A good **hub** points to many good authorities, and a good
**authority** is pointed to by many good hubs. This sounds circular, but
it is computed like eigenvector centrality: all pages start with the
same scores, then every authority score is updated from the hub scores
of the pages linking to it, and every hub score from the authority
scores of the pages it links to. This is repeated until the scores no
longer change. On a website, a page with a curated list of links is a
hub and the pages it links to are authorities.

``` r

hits <- hits_scores(site)
round(hits$hub, 3)
#>        Home Get started  Centrality       Paths Communities        News 
#>       0.572       1.000       0.624       0.712       0.712       0.446 
#>   Reference 
#>       0.000
round(hits$authority, 3)
#>        Home Get started  Centrality       Paths Communities        News 
#>       0.000       0.141       0.596       0.399       0.246       0.141 
#>   Reference 
#>       1.000
```

“Get started” is the best hub, because it links to the main articles and
to the reference, which are the best authorities.

[`alpha_centrality()`](https://r.igraph.org/reference/alpha_centrality.md)
and
[`power_centrality()`](https://r.igraph.org/reference/power_centrality.md)
are further variants of eigenvector centrality. They are used less
often; see their documentation for details.

## Centralization

The measures above score individual vertices. **Centralization**
summarizes a whole graph: it measures how much the graph is organized
around a few central vertices.
[`centr_degree()`](https://r.igraph.org/reference/centr_degree.md),
[`centr_betw()`](https://r.igraph.org/reference/centr_betw.md),
[`centr_clo()`](https://r.igraph.org/reference/centr_clo.md) and
[`centr_eigen()`](https://r.igraph.org/reference/centr_eigen.md) compute
it for the corresponding centrality measure. By default the result is
normalized, so that the most centralized graph of the same size, a star,
scores 1:

``` r

centr_degree(g)$centralization
#> [1] 0.1909091
centr_betw(g)$centralization
#> [1] 0.2548148
centr_degree(make_star(11, mode = "undirected"))$centralization
#> [1] 0.8181818
```

Our friendship network is far from a star: several people have about as
many friends as the most popular one.

## Interpreting centrality scores

- **Compare within a graph, not across graphs.** Raw scores depend on
  the size and density of the graph. Many functions have a `normalized`
  argument that rescales the scores, which helps, but comparisons across
  very different graphs remain difficult.
- **Rankings are often more informative than values.** The difference
  between a betweenness of 12 and 15 has no intuitive meaning, but
  knowing which vertices rank highest does.
- **Choose the measure that fits the question.** If you are interested
  in who can spread information quickly, closeness is a natural choice;
  if you want to know who controls the flow of information, betweenness
  fits better.
- **Check how weights are interpreted.** As shown above, the same weight
  attribute can mean opposite things for different functions.

## Further reading

- Freeman, L. C. (1978). Centrality in social networks conceptual
  clarification. *Social Networks*, 1(3), 215–239.
  <https://doi.org/10.1016/0378-8733(78)90021-7>
- Bonacich, P. (1987). Power and centrality: A family of measures.
  *American Journal of Sociology*, 92(5), 1170–1182.
  <https://doi.org/10.1086/228631>
- Brin, S., & Page, L. (1998). The anatomy of a large-scale hypertextual
  Web search engine. *Computer Networks and ISDN Systems*, 30(1–7),
  107–117. <https://doi.org/10.1016/S0169-7552(98)00110-X>
- Kleinberg, J. M. (1999). Authoritative sources in a hyperlinked
  environment. *Journal of the ACM*, 46(5), 604–632.
  <https://doi.org/10.1145/324133.324140>
- Borgatti, S. P. (2005). Centrality and network flow. *Social
  Networks*, 27(1), 55–71.
  <https://doi.org/10.1016/j.socnet.2004.11.008>
- Estrada, E., & Rodríguez-Velázquez, J. A. (2005). Subgraph centrality
  in complex networks. *Physical Review E*, 71(5), 056103.
  <https://doi.org/10.1103/PhysRevE.71.056103>
