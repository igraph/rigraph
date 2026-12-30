# Importing, Exporting and Converting Graphs

``` r

library(igraph)
```

Network data rarely starts out as an igraph object. It usually comes as
a spreadsheet of relationships, a matrix, or a file written by another
program. This vignette shows how to turn such data into an igraph graph
and back, and how to exchange graphs with files and other R packages.

## From data frames

The most common way to create a graph is
[`graph_from_data_frame()`](https://r.igraph.org/reference/graph_from_data_frame.md).
It is also the most flexible one: almost any raw data, whether it comes
from a spreadsheet, a database or an API, can be brought into the shape
of a data frame first.
[`graph_from_data_frame()`](https://r.igraph.org/reference/graph_from_data_frame.md)
takes a data frame of edges and, optionally, a data frame of vertices.

- In the edge data frame, the first two columns give the endpoints of
  each edge. All other columns become edge attributes.
- In the vertex data frame, the first column gives the vertex names. All
  other columns become vertex attributes.

As an example, we record how many emails five colleagues sent to each
other. Each row of `contacts` is one sender–recipient pair, and `people`
describes the colleagues:

``` r

contacts <- tibble::tribble(
  ~from, ~to,    ~emails,
  "Ben", "Ana",  4,
  "Ben", "Cai",  2,
  "Cai", "Ana",  7,
  "Dee", "Cai",  1,
  "Dee", "Eli",  3,
  "Eli", "Dee",  5
)
people <- tibble::tribble(
  ~name, ~age, ~team,
  "Ana", 48,   "A",
  "Ben", 33,   "A",
  "Cai", 45,   "B",
  "Dee", 34,   "B",
  "Eli", 21,   "B"
)
g <- graph_from_data_frame(contacts, directed = TRUE, vertices = people)
g
#> ── <igraph> ───────────────────────────────────────────────────────── bbbf95a ──
#> ℹ directed · named
#> ℹ 5 vertices · 6 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → vertex: name <chr>, age <dbl>, team <chr>
#> → edge:   emails <dbl>
#> 
#> ── Edges (vertex names) ────────────────────────────────────────────────────────
#> [1] Ben → Ana  Ben → Cai  Cai → Ana  Dee → Cai  Dee → Eli  Eli → Dee
```

``` r

plot(
  g,
  layout = cbind(c(0, 0, 1, 2, 3), c(1, -1, 0, 0.6, -0.6)),
  vertex.color = ifelse(V(g)$team == "A", "salmon", "lightblue"),
  vertex.size = 30,
  vertex.label.color = "black",
  edge.width = E(g)$emails,
  edge.arrow.size = 0.5,
  edge.curved = 0.2
)
```

![](import_export_files/figure-html/plot_graph-1.png)

The vertex data frame is optional, but it has two advantages:

- It lets you add vertex attributes in one go.
- It lets you include vertices that have no edges at all, which would
  otherwise be missing from the graph.

Every vertex mentioned in the edge data frame must appear in the vertex
data frame.

Because `emails` is the only extra column of `contacts`, it becomes an
edge attribute. The number of emails measures how strong the contact
between two colleagues is, so it is natural to use it as an edge weight.
igraph only uses an edge attribute as weights automatically if it is
called `weight`, so the graph is not weighted yet. Either call the
column `weight` in the data frame, or copy it after creating the graph:

``` r

is_weighted(g)
#> [1] FALSE
E(g)$weight <- E(g)$emails
is_weighted(g)
#> [1] TRUE
```

Keep in mind that functions interpret weights differently: some treat
them as the strength of a connection, others as a cost or distance.
[Centrality](https://r.igraph.org/articles/centrality.md) and [Paths,
Distances and Flows](https://r.igraph.org/articles/paths.md) discuss
this in more detail.

[`as_data_frame()`](https://r.igraph.org/reference/graph_from_data_frame.md)
turns a graph back into data frames. Use `what = "both"` to get the
edges and the vertices at the same time:

``` r

as_data_frame(g, what = "edges")
#>   from  to emails weight
#> 1  Ben Ana      4      4
#> 2  Ben Cai      2      2
#> 3  Cai Ana      7      7
#> 4  Dee Cai      1      1
#> 5  Dee Eli      3      3
#> 6  Eli Dee      5      5
dfs <- as_data_frame(g, what = "both")
dfs$vertices
#>     name age team
#> Ana  Ana  48    A
#> Ben  Ben  33    A
#> Cai  Cai  45    B
#> Dee  Dee  34    B
#> Eli  Eli  21    B
```

This round trip is a convenient way to work on the attributes with dplyr
or other data frame tools and then rebuild the graph. For example, to
keep only the contacts with at least five emails and add a vertex
attribute that flags the senior colleagues:

``` r

dfs <- as_data_frame(g, what = "both")
dfs$edges <- dfs$edges[dfs$edges$emails >= 5, ]
dfs$vertices$senior <- dfs$vertices$age >= 40
g_strong <- graph_from_data_frame(dfs$edges, vertices = dfs$vertices)
g_strong
#> ── <igraph> ───────────────────────────────────────────────────────── 6622627 ──
#> ℹ directed · named · weighted
#> ℹ 5 vertices · 2 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → vertex: name <chr>, age <dbl>, team <chr>, senior <lgl>
#> → edge:   emails <dbl>, weight <dbl>
#> 
#> ── Edges (vertex names) ────────────────────────────────────────────────────────
#> [1] Cai → Ana  Eli → Dee
```

Because the vertex data frame is passed along, colleagues who lose all
their contacts, here Ben, stay in the graph.

## From matrices: edge lists and adjacency matrices

An **edge list** is a two-column matrix with one row per edge.
[`as_edgelist()`](https://r.igraph.org/reference/as_edgelist.md) returns
the edge list of a graph, and
[`graph_from_edgelist()`](https://r.igraph.org/reference/graph_from_edgelist.md)
creates a graph from one:

``` r

el <- as_edgelist(g)
el
#>      [,1]  [,2] 
#> [1,] "Ben" "Ana"
#> [2,] "Ben" "Cai"
#> [3,] "Cai" "Ana"
#> [4,] "Dee" "Cai"
#> [5,] "Dee" "Eli"
#> [6,] "Eli" "Dee"
graph_from_edgelist(el, directed = TRUE)
#> ── <igraph> ───────────────────────────────────────────────────────── 4a65279 ──
#> ℹ directed · named
#> ℹ 5 vertices · 6 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → vertex: name <chr>
#> 
#> ── Edges (vertex names) ────────────────────────────────────────────────────────
#> [1] Ben → Ana  Ben → Cai  Cai → Ana  Dee → Cai  Dee → Eli  Eli → Dee
```

An edge list only contains the structure: the attributes, and the
vertices without edges, are lost.

An **adjacency matrix** has one row and one column per vertex. The entry
in row `i` and column `j` says whether there is an edge from vertex `i`
to vertex `j`.
[`as_adjacency_matrix()`](https://r.igraph.org/reference/as_adjacency_matrix.md)
returns the adjacency matrix of a graph. It returns a sparse matrix from
the Matrix package by default, which uses far less memory for large
graphs. If the graph has a `weight` edge attribute, the matrix contains
the weights. Use `weights = NA` to get a plain matrix of zeros and ones
instead, or pass a vector to use other values:

``` r

as_adjacency_matrix(g)
#> 5 x 5 sparse Matrix of class "dgCMatrix"
#>     Ana Ben Cai Dee Eli
#> Ana   .   .   .   .   .
#> Ben   4   .   2   .   .
#> Cai   7   .   .   .   .
#> Dee   .   .   1   .   3
#> Eli   .   .   .   5   .
m <- as_adjacency_matrix(g, weights = NA, sparse = FALSE)
m
#>     Ana Ben Cai Dee Eli
#> Ana   0   0   0   0   0
#> Ben   1   0   1   0   0
#> Cai   1   0   0   0   0
#> Dee   0   0   1   0   1
#> Eli   0   0   0   1   0
```

Use
[`graph_from_adjacency_matrix()`](https://r.igraph.org/reference/graph_from_adjacency_matrix.md)
to create a graph from an adjacency matrix. The `mode` argument says how
to read the matrix:

- `"directed"` creates a directed graph and reads every entry.
- `"undirected"` creates an undirected graph and requires a symmetric
  matrix.
- `"upper"` and `"lower"` create an undirected graph from the upper or
  lower triangle of the matrix and ignore the other half.
- `"max"`, `"min"` and `"plus"` create an undirected graph from a matrix
  that is not symmetric. For each pair of vertices, they use the larger
  of the two entries, the smaller one, or their sum.

With `weighted = TRUE`, the values of the matrix become edge weights;
otherwise they are read as the number of edges between two vertices. A
loop of an undirected graph counts twice on the diagonal, so that the
row sums are the degrees; both functions take `loops = "once"` for a
matrix that has the number of loops on its diagonal.

``` r

graph_from_adjacency_matrix(m, mode = "directed")
#> ── <igraph> ───────────────────────────────────────────────────────── 754298a ──
#> ℹ directed · named
#> ℹ 5 vertices · 6 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → vertex: name <chr>
#> 
#> ── Edges (vertex names) ────────────────────────────────────────────────────────
#> [1] Ben → Ana  Cai → Ana  Ben → Cai  Dee → Cai  Eli → Dee  Dee → Eli
graph_from_adjacency_matrix(m, mode = "max")
#> ── <igraph> ───────────────────────────────────────────────────────── 8680179 ──
#> ℹ undirected · named
#> ℹ 5 vertices · 5 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → vertex: name <chr>
#> 
#> ── Edges (vertex names) ────────────────────────────────────────────────────────
#> [1] Ana ─ Ben  Ana ─ Cai  Ben ─ Cai  Cai ─ Dee  Dee ─ Eli
```

The second call ignores the directions: Dee and Eli, who email each
other, are now connected by a single undirected edge.

[`graph_from_adjacency_matrix()`](https://r.igraph.org/reference/graph_from_adjacency_matrix.md)
also accepts sparse matrices directly. For bipartite data stored as a
matrix of rows and columns of different kinds, see [Bipartite
Networks](https://r.igraph.org/articles/bipartite.md).

## From adjacency lists

An **adjacency list** stores, for each vertex, the vertices it is
connected to.
[`as_adj_list()`](https://r.igraph.org/reference/as_adj_list.md) returns
one, and
[`graph_from_adj_list()`](https://r.igraph.org/reference/graph_from_adj_list.md)
creates a graph from one:

``` r

al <- as_adj_list(g, mode = "out")
al$Ben
#> ── <vertex sequence> 2/5 · named · from bbbf95a ────────────────────────────────
#> [1] Ana Cai
graph_from_adj_list(al, mode = "out")
#> ── <igraph> ───────────────────────────────────────────────────────── 144713b ──
#> ℹ directed
#> ℹ 5 vertices · 6 edges
#> 
#> ── Edges ───────────────────────────────────────────────────────────────────────
#> [1] 2 → 1  2 → 3  3 → 1  4 → 3  4 → 5  5 → 4
```

The adjacency list does not store vertex names, so the new graph has
none.

> ⚠️ **Edge lists, adjacency matrices and adjacency lists are three
> different things.** Despite its name, an *edge list* is a matrix with
> two columns. An *adjacency matrix* is a square matrix with one row and
> one column per vertex. An *adjacency list* is an R list with one
> element per vertex. Make sure to use the function that matches the
> shape of your data.

## Typing graphs by hand

For small graphs,
[`graph_from_literal()`](https://r.igraph.org/reference/graph_from_literal.md)
(or [`make_graph()`](https://r.igraph.org/reference/make_graph.md) with
a formula) is often the quickest way. Vertices are given by their names,
and the operators between them define the edges:

- `-` creates an undirected edge.
- `-+` creates a directed edge that points towards the `+`: `A -+ B` is
  an edge from `A` to `B`, and `A +- B` an edge from `B` to `A`.
- `+-+` creates two directed edges, one in each direction.
- `:` connects every vertex on one side with every vertex on the other:
  `A - B:C` creates the edges `A - B` and `A - C`.

``` r

graph_from_literal(Ana - Ben:Cai, Cai - Dee)
#> ── <igraph> ───────────────────────────────────────────────────────── d5f78db ──
#> ℹ undirected · named
#> ℹ 4 vertices · 3 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → vertex: name <chr>
#> 
#> ── Edges (vertex names) ────────────────────────────────────────────────────────
#> [1] Ana ─ Ben  Ana ─ Cai  Cai ─ Dee
graph_from_literal(Ana -+ Ben, Ben -+ Cai:Dee, Dee +-+ Ana)
#> ── <igraph> ───────────────────────────────────────────────────────── 5b12a80 ──
#> ℹ directed · named
#> ℹ 4 vertices · 5 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → vertex: name <chr>
#> 
#> ── Edges (vertex names) ────────────────────────────────────────────────────────
#> [1] Ana → Ben  Ben → Cai  Ben → Dee  Ana → Dee  Dee → Ana
```

A graph is directed as soon as one of the operators contains a `+`. In
such a graph, a plain `-` creates no edge at all, so use `-+`, `+-` or
`+-+` for every edge.

## Reading and writing files

[`write_graph()`](https://r.igraph.org/reference/write_graph.md) and
[`read_graph()`](https://r.igraph.org/reference/read_graph.md) exchange
graphs with other programs. The `format` argument selects the file
format:

| Format | Read | Write | Keeps attributes | Notes |
|----|:--:|:--:|----|----|
| `"graphml"` | ✅ | ✅ | ✅ | XML-based, widely supported (Gephi, Cytoscape, NetworkX) |
| `"gml"` | ✅ | ✅ | ✅ | plain text, supported by many tools |
| `"pajek"` | ✅ | ✅ | some | format of the Pajek program |
| `"edgelist"` | ✅ | ✅ | ❌ | one edge per line, as numeric vertex IDs |
| `"ncol"` | ✅ | ✅ | names, weights | one edge per line, with vertex names |
| `"lgl"` | ✅ | ✅ | names, weights | format of the Large Graph Layout program |
| `"dot"` | ❌ | ✅ | ✅ | Graphviz |
| `"leda"` | ❌ | ✅ | some | LEDA library |
| `"dimacs"` | ✅ | ✅ | ❌ | flow problems |
| `"dl"` | ✅ | ❌ | names, weights | UCINET |
| `"graphdb"` | ✅ | ❌ | ❌ | graph database for isomorphism testing |

GraphML is the best choice if you want to keep attributes and exchange
graphs with other software. The examples below write to temporary files
that are deleted automatically, using
[`withr::local_tempfile()`](https://withr.r-lib.org/reference/with_tempfile.html):

``` r

file <- withr::local_tempfile(fileext = ".graphml")
write_graph(g, file, format = "graphml")
g_read <- read_graph(file, format = "graphml")
g_read
#> ── <igraph> ───────────────────────────────────────────────────────── 3d8b228 ──
#> ℹ directed · named · weighted
#> ℹ 5 vertices · 6 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → vertex: name <chr>, age <dbl>, team <chr>, id <chr>
#> → edge:   emails <dbl>, weight <dbl>
#> 
#> ── Edges (vertex names) ────────────────────────────────────────────────────────
#> [1] Ben → Ana  Ben → Cai  Cai → Ana  Dee → Cai  Dee → Eli  Eli → Dee
```

The attributes survive the round trip; igraph adds an `id` vertex
attribute with the identifiers used in the file. GraphML cannot store
every R object, though. Attributes that are lists or other complex
objects are dropped or converted.

Simpler formats lose more information. The `"edgelist"` format, for
example, only keeps the structure and refers to vertices by their
numeric ID, counting from zero:

``` r

file <- withr::local_tempfile(fileext = ".txt")
write_graph(g, file, format = "edgelist")
readLines(file)
#> [1] "1 0" "1 2" "2 0" "3 2" "3 4" "4 3"
```

### Which format to use for storing graphs

- **For your own work in R**, use
  [`saveRDS()`](https://rdrr.io/r/base/readRDS.html) and
  [`readRDS()`](https://rdrr.io/r/base/readRDS.html). This keeps
  everything, including attributes of any type, but the file can only be
  read by R.
- **For long-term storage and sharing**, prefer open, text-based
  formats. Two CSV files, one for the edges and one for the vertices,
  written from `as_data_frame(g, what = "both")`, can be read by almost
  any software, are easy to inspect, and show readable differences under
  version control. GraphML is a good alternative if the files are going
  to be opened by other network software.

``` r

saveRDS(g, "my_graph.rds")
g <- readRDS("my_graph.rds")

dfs <- as_data_frame(g, what = "both")
write.csv(dfs$edges, "edges.csv", row.names = FALSE)
write.csv(dfs$vertices, "vertices.csv", row.names = FALSE)
g <- graph_from_data_frame(read.csv("edges.csv"), vertices = read.csv("vertices.csv"))
```

## Ready-made datasets

You do not always need to bring your own data. Many network datasets
that are commonly used in teaching and research are available in the
[igraphdata](https://CRAN.R-project.org/package=igraphdata) package, and
[`make_graph()`](https://r.igraph.org/reference/make_graph.md) contains
some famous small graphs such as the karate club network,
`make_graph("Zachary")`. [Generators for
Graphs](https://r.igraph.org/articles/graph_generators.md) shows how to
create graphs with a given structure or from random graph models.

## Other R packages

Several R packages have their own graph classes. igraph can convert to
and from some of them:

| Package | Class | From igraph | To igraph |
|----|----|----|----|
| [graph](https://bioconductor.org/packages/graph/) (Bioconductor) | `graphNEL` | [`as_graphnel()`](https://r.igraph.org/reference/as_graphnel.md) | [`graph_from_graphnel()`](https://r.igraph.org/reference/graph_from_graphnel.md) |
| [ape](https://CRAN.R-project.org/package=ape) | `phylo` | `as_phylo()` |  |
| [Matrix](https://CRAN.R-project.org/package=Matrix) | sparse matrices | [`as_adjacency_matrix()`](https://r.igraph.org/reference/as_adjacency_matrix.md) | [`graph_from_adjacency_matrix()`](https://r.igraph.org/reference/graph_from_adjacency_matrix.md) |
| [network](https://CRAN.R-project.org/package=network) (statnet) | `network` | `intergraph::asNetwork()` | `intergraph::asIgraph()` |
| [tidygraph](https://CRAN.R-project.org/package=tidygraph) | `tbl_graph` | `tidygraph::as_tbl_graph()` | not needed |

Converting to and from the `network` class requires the
[intergraph](https://CRAN.R-project.org/package=intergraph) package. The
tidygraph package builds on igraph, so a `tbl_graph` *is* an igraph
object and all igraph functions work on it directly. When no direct
conversion exists, go through a data frame or a matrix: almost every
graph package can read and write one of the two.

## What next?

Once your data is in igraph:

- [Vertices, Edges and
  Attributes](https://r.igraph.org/articles/vertices_edges.md) shows how
  to select vertices and edges and work with their attributes.
- [Descriptive Statistics for
  Graphs](https://r.igraph.org/articles/descriptives.md) shows how to
  get a first overview of a network.
- [Centrality](https://r.igraph.org/articles/centrality.md) and
  [Community
  Detection](https://r.igraph.org/articles/community_detection.md)
  introduce two of the most common kinds of analysis.
