# dfs() deprecated arguments

    Code
      d <- dfs(g, root = 2, unreachable = FALSE, neimode = "out", father = TRUE)
    Condition
      Error:
      ! The `neimode` argument of `dfs()` was deprecated in igraph 1.3.0 and is now defunct.
      i Please use the `mode` argument instead.

# bfs() works

    Code
      g <- graph_from_literal(a - +b - +c, z - +a, d)
      bfs(g, root = 2, mode = "out", unreachable = FALSE, order = TRUE, rank = TRUE,
        parent = TRUE, pred = TRUE, succ = TRUE, dist = TRUE)
    Output
      $root
      [1] 2
      
      $mode
      [1] "out"
      
      $order
      + 2/5 vertices, named:
      [1] b c
      
      $rank
      a b c z d 
      0 1 2 0 0 
      
      $parent
      + 5/5 vertices, named:
         a    b    c    z    d 
      <NA> <NA>    b <NA> <NA> 
      
      $pred
      + 5/5 vertices, named:
         a    b    c    z    d 
      <NA> <NA>    b <NA> <NA> 
      
      $succ
      + 5/5 vertices, named:
         a    b    c    z    d 
      <NA>    c <NA> <NA> <NA> 
      
      $dist
       a  b  c  z  d 
      -1  0  1 -1 -1 
      
      $neimode
      [1] "out"
      
      $father
      + 5/5 vertices, named:
         a    b    c    z    d 
      <NA> <NA>    b <NA> <NA> 
      

# bfs() deprecated arguments

    Code
      b <- bfs(g, root = 2, neimode = "out", unreachable = FALSE, order = TRUE, rank = TRUE,
        father = TRUE, pred = TRUE, succ = TRUE, dist = TRUE)
    Condition
      Error:
      ! The `neimode` argument of `bfs()` was deprecated in igraph 1.3.0 and is now defunct.
      i Please use the `mode` argument instead.

# distances() with Johnson's algorithm supports all modes

    Code
      distances(g, mode = "all", algorithm = "johnson")
    Condition
      Error in `distances()`:
      ! Undirected graph with negative weight. Negative cycle detected while calculating shortest paths
      Source: <file>:<line>

# shortest_paths() requires exactly one, non-negative `from` vertex

    Code
      shortest_paths(g, from = c(1, 2), to = 3)
    Condition
      Error in `shortest_paths()`:
      ! `from` must specify exactly one vertex, not 2.
    Code
      shortest_paths(g, from = -1, to = 3)
    Condition
      Error in `shortest_paths()`:
      ! `from` must be a positive vertex ID, not a negative one.

# k_shortest_paths() rejects arguments in `...` (#3206)

    Code
      k_shortest_paths(g, 1, 5, k = 1, rep(1, 5))
    Condition
      Error in `k_shortest_paths()`:
      ! `...` must be empty.
      x Problematic argument:
      * ..1 = rep(1, 5)
      i Did you forget to name an argument?

# laplacian_matrix() works

    Code
      laplacian_matrix(Ai, normalization = "unnormalized")
    Output
      3 x 3 sparse Matrix of class "dgCMatrix"
                         
      [1,]  410 -210 -200
      [2,] -210  590 -380
      [3,] -200 -380  580

# shortest_paths() returns inbound edges as an edge sequence

    Code
      print(res$inbound_edges)
    Output
      + 5/5 edges:
      [1] NA->NA  1-> 2  2-> 3 NA->NA NA->NA

---

    Code
      print(res$inbound_edges)
    Output
      -- <edge sequence> 5/5 ---------------------------------------------------------
      [1] NA      1 -> 2  2 -> 3  NA      NA     

# subcomponent() needs exactly one vertex

    Code
      subcomponent(g, 1:2)
    Condition
      Error in `subcomponent()`:
      ! `vertex` must specify exactly one vertex, not 2.

---

    Code
      subcomponent(g, integer())
    Condition
      Error in `subcomponent()`:
      ! `vertex` must specify exactly one vertex, not 0.

# subcomponent() rejects a negative vertex ID

    Code
      subcomponent(g, -1, mode = "all")
    Condition
      Error in `subcomponent()`:
      ! `vertex` must be a positive vertex ID, not a negative one.

# degree(v = ) is deprecated but still works

    Code
      res_legacy <- degree(g, v = 1:3)
    Condition
      Warning:
      The `v` argument of `degree()` is deprecated as of igraph 3.0.0.
      i Please use the `vertices` argument instead.

# degree() rejects `vertices` supplied both directly and as `v`

    Code
      degree(g, vertices = 1:3, v = 1:3)
    Condition
      Error in `degree()`:
      ! Argument `vertices` of `degree()` was supplied more than once.
      i It was also supplied via its legacy name `v`.

# edge queries with `eids = ` are deprecated but still work

    Code
      res <- which_multiple(g, eids = 4:5)
    Condition
      Warning:
      The `eids` argument of `which_multiple()` is deprecated as of igraph 3.0.0.
      i Please use the `edges` argument instead.

# a defaulted `mode` on a directed graph warns about the coming change (#622)

    Code
      degree(g)
    Condition
      Warning:
      Relying on the default `mode = "all"` of `degree()` for a directed graph was deprecated in igraph 3.0.0.
      i The default will change to `mode = "out"` in a future version.
      i Pass `mode = "all"` to keep the current behavior.
    Output
      [1] 2 2 2 2 2

