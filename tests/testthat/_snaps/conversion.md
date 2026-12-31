# as.directed() deprecation

    Code
      is_directed(as.directed(g, mode = "mutual"))
    Condition
      Warning:
      `as.directed()` was deprecated in igraph 2.1.0.
      i Please use `as_directed()` instead.
    Output
      [1] TRUE

# as.undirected() deprecation

    Code
      is_directed(as.undirected(g, mode = "collapse"))
    Condition
      Warning:
      `as.undirected()` was deprecated in igraph 2.1.0.
      i Please use `as_undirected()` instead.
    Output
      [1] FALSE

# as_adjacency_matrix() errors well -- sparse

    Code
      as_adjacency_matrix(g, weights = "bla")
    Condition
      Error in `as_adjacency_matrix()`:
      ! No such edge attribute

---

    Code
      as_adjacency_matrix(g, weights = "bla")
    Condition
      Error in `as_adjacency_matrix()`:
      ! The "bla" edge attribute must be numeric or logical.
      i Pass `weights = NA` to ignore it.

# as_adjacency_matrix() warns about the new default only when it matters

    Code
      res <- as_adjacency_matrix(g, sparse = FALSE)
    Condition
      Warning in `as_adjacency_matrix()`:
      `as_adjacency_matrix()` counts a loop of an undirected graph twice on the diagonal of the adjacency matrix as of igraph 3.0.0; it counted once before.
      i Give `loops` to choose: `loops = "twice"` keeps the new behavior, `loops = "once"` the earlier one.
      This warning is displayed once per session.

# as_adjacency_matrix() errors well -- dense

    Code
      as_adjacency_matrix(g, weights = "bla", sparse = FALSE)
    Condition
      Error in `as_adjacency_matrix()`:
      ! No such edge attribute

---

    Code
      as_adjacency_matrix(g, weights = "bla", sparse = FALSE)
    Condition
      Error in `as_adjacency_matrix()`:
      ! The "bla" edge attribute must be numeric or logical.
      i Pass `weights = NA` to ignore it.

# as_adjacency_matrix() errors on wrong-length weights vector

    Code
      as_adjacency_matrix(g, weights = c(1, 2, 3), sparse = FALSE)
    Condition
      Error in `as_adjacency_matrix()`:
      ! `weights` must have length equal to the number of edges in the graph.
      i Expected length 6, got 3.

---

    Code
      as_adjacency_matrix(g, weights = c(1, 2, 3), sparse = TRUE)
    Condition
      Error in `as_adjacency_matrix()`:
      ! `weights` must have length equal to the number of edges in the graph.
      i Expected length 6, got 3.

# as_adjacency_matrix() errors on non-numeric weights

    Code
      as_adjacency_matrix(g, weights = list(1, 2, 3, 4, 5, 6))
    Condition
      Error in `as_adjacency_matrix()`:
      ! `weights` must be `NULL`, `NA`, a numeric vector, or an edge attribute name.

# as_adjacency_matrix(attr =) is deprecated but still works

    Code
      A <- as_adjacency_matrix(g, attr = "weight", sparse = FALSE)
    Condition
      Warning:
      The `attr` argument of `as_adjacency_matrix()` is deprecated as of igraph 3.0.0.
      i Please use the `weights` argument instead.

# the `attr` deprecation warning spells out the NULL translation

    Code
      A <- as_adjacency_matrix(g, attr = NULL, sparse = FALSE)
    Condition
      Warning:
      The `attr` argument of `as_adjacency_matrix()` is deprecated as of igraph 3.0.0.
      i Please use the `weights` argument instead.
      i `attr = NULL` becomes `weights = NA`, not `weights = NULL`.

---

    Code
      B <- as_adjacency_matrix(g, attr = "weight", sparse = FALSE)
    Condition
      Warning:
      The `attr` argument of `as_adjacency_matrix()` is deprecated as of igraph 3.0.0.
      i Please use the `weights` argument instead.

# as_biadjacency_matrix(attr =) is deprecated but still works

    Code
      A <- as_biadjacency_matrix(g, attr = "weight", sparse = FALSE)
    Condition
      Warning:
      The `attr` argument of `as_biadjacency_matrix()` is deprecated as of igraph 3.0.0.
      i Please use the `weights` argument instead.

# as_edgelist() checks `flat`

    Code
      as_edgelist(g, flat = NA)
    Condition
      Error in `as_edgelist()`:
      ! `flat` must be `TRUE` or `FALSE`, not `NA`.
    Code
      as_edgelist(g, flat = "yes")
    Condition
      Error in `as_edgelist()`:
      ! `flat` must be `TRUE` or `FALSE`, not the string "yes".

# as_long_data_frame() works correctly with and without names

    Code
      ring <- make_ring(3)
      as_long_data_frame(ring)
    Output
        from to
      1    1  2
      2    2  3
      3    1  3
    Code
      V(ring)$name <- letters[1:3]
      as_long_data_frame(ring)
    Output
        from to from_name to_name
      1    1  2         a       b
      2    2  3         b       c
      3    1  3         a       c
    Code
      V(ring)$score <- LETTERS[1:3]
      as_long_data_frame(ring)
    Output
        from to from_name from_score to_name to_score
      1    1  2         a          A       b        B
      2    2  3         b          B       c        C
      3    1  3         a          A       c        C
    Code
      E(ring)$info <- 3:1
      as_long_data_frame(ring)
    Output
        from to info from_name from_score to_name to_score
      1    1  2    3         a          A       b        B
      2    2  3    2         b          B       c        C
      3    1  3    1         a          A       c        C

# graph_from_data_frame(vertex_ids = TRUE) errors

    Code
      graph_from_data_frame(data.frame(from = "a", to = "b"), vertex_ids = TRUE)
    Condition
      Error in `graph_from_data_frame()`:
      ! The first two columns of `d` must contain positive whole numbers if `vertex_ids = TRUE`.
    Code
      graph_from_data_frame(data.frame(from = 1.5, to = 2), vertex_ids = TRUE)
    Condition
      Error in `graph_from_data_frame()`:
      ! The first two columns of `d` must contain positive whole numbers if `vertex_ids = TRUE`.
    Code
      graph_from_data_frame(data.frame(from = 0, to = 2), vertex_ids = TRUE)
    Condition
      Error in `graph_from_data_frame()`:
      ! The first two columns of `d` must contain positive whole numbers if `vertex_ids = TRUE`.
    Code
      graph_from_data_frame(data.frame(from = Inf, to = 2), vertex_ids = TRUE)
    Condition
      Error in `graph_from_data_frame()`:
      ! The first two columns of `d` must contain positive whole numbers if `vertex_ids = TRUE`.
    Code
      graph_from_data_frame(data.frame(from = 1, to = 4), vertices = data.frame(a = 1:
        3), vertex_ids = TRUE)
    Condition
      Error in `graph_from_data_frame()`:
      ! Some vertex IDs in `d` are larger than the number of rows in `vertices` (3).
    Code
      graph_from_data_frame(data.frame(from = 1, to = 2), vertex_ids = NA)
    Condition
      Error in `graph_from_data_frame()`:
      ! `vertex_ids` must be `TRUE` or `FALSE`, not `NA`.

# graph_from_data_frame() hints at `vertex_ids` for numeric edges

    Code
      graph_from_data_frame(data.frame(from = 2, to = 3), vertices = data.frame(a = letters[
        1:4]))
    Condition
      Error in `graph_from_data_frame()`:
      ! Some vertex names in `d` are not listed in `vertices`
      i Use `vertex_ids = TRUE` if `d` contains numeric vertex IDs.
    Code
      graph_from_data_frame(data.frame(from = 1, to = 2), vertices = data.frame(
        row.names = 1:2))
    Condition
      Error in `graph_from_data_frame()`:
      ! `vertices` contains no columns.
      i Use `vertex_ids = TRUE` if `d` contains numeric vertex IDs.
    Code
      graph_from_data_frame(data.frame(from = "x", to = "y"), vertices = data.frame(
        name = c("a", "b")))
    Condition
      Error in `graph_from_data_frame()`:
      ! Some vertex names in `d` are not listed in `vertices`

# graph_from_edgelist errors for NAs

    Code
      graph_from_edgelist(A)
    Condition
      Error in `graph_from_edgelist()`:
      ! Cannot create a graph object because the edgelist contains NAs.

# as_adjacency_matrix() comprehensive snapshot tests

    Code
      as_adjacency_matrix(g_dir_unwt, sparse = TRUE)
    Output
      3 x 3 sparse Matrix of class "dgCMatrix"
                
      [1,] . 1 .
      [2,] . 1 1
      [3,] 1 . .

---

    Code
      as_adjacency_matrix(g_dir_unwt, type = "upper", sparse = TRUE)
    Output
      3 x 3 sparse Matrix of class "dgCMatrix"
                
      [1,] . 1 .
      [2,] . 1 1
      [3,] 1 . .

---

    Code
      as_adjacency_matrix(g_dir_unwt, type = "lower", sparse = TRUE)
    Output
      3 x 3 sparse Matrix of class "dgCMatrix"
                
      [1,] . 1 .
      [2,] . 1 1
      [3,] 1 . .

---

    Code
      as_adjacency_matrix(g_dir_unwt, sparse = FALSE)
    Output
           [,1] [,2] [,3]
      [1,]    0    1    0
      [2,]    0    1    1
      [3,]    1    0    0

---

    Code
      as_adjacency_matrix(g_dir_unwt, type = "upper", sparse = FALSE)
    Output
           [,1] [,2] [,3]
      [1,]    0    1    0
      [2,]    0    1    1
      [3,]    1    0    0

---

    Code
      as_adjacency_matrix(g_dir_unwt, type = "lower", sparse = FALSE)
    Output
           [,1] [,2] [,3]
      [1,]    0    1    0
      [2,]    0    1    1
      [3,]    1    0    0

---

    Code
      as_adjacency_matrix(g_dir_wt, weights = "weight", sparse = TRUE)
    Output
      3 x 3 sparse Matrix of class "dgCMatrix"
                      
      [1,] .   1.5 .  
      [2,] .   0.5 2.3
      [3,] 3.7 .   .  

---

    Code
      as_adjacency_matrix(g_dir_wt, weights = "weight", type = "upper", sparse = TRUE)
    Output
      3 x 3 sparse Matrix of class "dgCMatrix"
                      
      [1,] .   1.5 .  
      [2,] .   0.5 2.3
      [3,] 3.7 .   .  

---

    Code
      as_adjacency_matrix(g_dir_wt, weights = "weight", type = "lower", sparse = TRUE)
    Output
      3 x 3 sparse Matrix of class "dgCMatrix"
                      
      [1,] .   1.5 .  
      [2,] .   0.5 2.3
      [3,] 3.7 .   .  

---

    Code
      as_adjacency_matrix(g_dir_wt, weights = "weight", sparse = FALSE)
    Output
           [,1] [,2] [,3]
      [1,]  0.0  1.5  0.0
      [2,]  0.0  0.5  2.3
      [3,]  3.7  0.0  0.0

---

    Code
      as_adjacency_matrix(g_dir_wt, weights = "weight", type = "upper", sparse = FALSE)
    Output
           [,1] [,2] [,3]
      [1,]  0.0  1.5  0.0
      [2,]  0.0  0.5  2.3
      [3,]  3.7  0.0  0.0

---

    Code
      as_adjacency_matrix(g_dir_wt, weights = "weight", type = "lower", sparse = FALSE)
    Output
           [,1] [,2] [,3]
      [1,]  0.0  1.5  0.0
      [2,]  0.0  0.5  2.3
      [3,]  3.7  0.0  0.0

---

    Code
      as_adjacency_matrix(g_undir_unwt, sparse = TRUE)
    Output
      3 x 3 sparse Matrix of class "dgCMatrix"
                
      [1,] . 1 1
      [2,] 1 . 1
      [3,] 1 1 .

---

    Code
      as_adjacency_matrix(g_undir_unwt, type = "upper", sparse = TRUE)
    Output
      3 x 3 sparse Matrix of class "dgCMatrix"
                
      [1,] . 1 1
      [2,] . . 1
      [3,] . . .

---

    Code
      as_adjacency_matrix(g_undir_unwt, type = "lower", sparse = TRUE)
    Output
      3 x 3 sparse Matrix of class "dgCMatrix"
                
      [1,] . . .
      [2,] 1 . .
      [3,] 1 1 .

---

    Code
      as_adjacency_matrix(g_undir_unwt, type = "both", sparse = TRUE)
    Output
      3 x 3 sparse Matrix of class "dgCMatrix"
                
      [1,] . 1 1
      [2,] 1 . 1
      [3,] 1 1 .

---

    Code
      as_adjacency_matrix(g_undir_unwt, sparse = FALSE)
    Output
           [,1] [,2] [,3]
      [1,]    0    1    1
      [2,]    1    0    1
      [3,]    1    1    0

---

    Code
      as_adjacency_matrix(g_undir_unwt, type = "upper", sparse = FALSE)
    Output
           [,1] [,2] [,3]
      [1,]    0    1    1
      [2,]    0    0    1
      [3,]    0    0    0

---

    Code
      as_adjacency_matrix(g_undir_unwt, type = "lower", sparse = FALSE)
    Output
           [,1] [,2] [,3]
      [1,]    0    0    0
      [2,]    1    0    0
      [3,]    1    1    0

---

    Code
      as_adjacency_matrix(g_undir_unwt, type = "both", sparse = FALSE)
    Output
           [,1] [,2] [,3]
      [1,]    0    1    1
      [2,]    1    0    1
      [3,]    1    1    0

---

    Code
      as_adjacency_matrix(g_undir_wt, weights = "weight", sparse = TRUE)
    Output
      3 x 3 sparse Matrix of class "dgCMatrix"
                      
      [1,] .   2.1 3.2
      [2,] 2.1 .   4.3
      [3,] 3.2 4.3 .  

---

    Code
      as_adjacency_matrix(g_undir_wt, weights = "weight", type = "upper", sparse = TRUE)
    Output
      3 x 3 sparse Matrix of class "dgCMatrix"
                    
      [1,] . 2.1 3.2
      [2,] . .   4.3
      [3,] . .   .  

---

    Code
      as_adjacency_matrix(g_undir_wt, weights = "weight", type = "lower", sparse = TRUE)
    Output
      3 x 3 sparse Matrix of class "dgCMatrix"
                    
      [1,] .   .   .
      [2,] 2.1 .   .
      [3,] 3.2 4.3 .

---

    Code
      as_adjacency_matrix(g_undir_wt, weights = "weight", type = "both", sparse = TRUE)
    Output
      3 x 3 sparse Matrix of class "dgCMatrix"
                      
      [1,] .   2.1 3.2
      [2,] 2.1 .   4.3
      [3,] 3.2 4.3 .  

---

    Code
      as_adjacency_matrix(g_undir_wt, weights = "weight", sparse = FALSE)
    Output
           [,1] [,2] [,3]
      [1,]  0.0  2.1  3.2
      [2,]  2.1  0.0  4.3
      [3,]  3.2  4.3  0.0

---

    Code
      as_adjacency_matrix(g_undir_wt, weights = "weight", type = "upper", sparse = FALSE)
    Output
           [,1] [,2] [,3]
      [1,]    0  2.1  3.2
      [2,]    0  0.0  4.3
      [3,]    0  0.0  0.0

---

    Code
      as_adjacency_matrix(g_undir_wt, weights = "weight", type = "lower", sparse = FALSE)
    Output
           [,1] [,2] [,3]
      [1,]  0.0  0.0    0
      [2,]  2.1  0.0    0
      [3,]  3.2  4.3    0

---

    Code
      as_adjacency_matrix(g_undir_wt, weights = "weight", type = "both", sparse = FALSE)
    Output
           [,1] [,2] [,3]
      [1,]  0.0  2.1  3.2
      [2,]  2.1  0.0  4.3
      [3,]  3.2  4.3  0.0

---

    Code
      as_adjacency_matrix(g_named, sparse = TRUE)
    Output
      3 x 3 sparse Matrix of class "dgCMatrix"
        A B C
      A . 1 .
      B . 1 1
      C 1 . .

---

    Code
      as_adjacency_matrix(g_named, sparse = FALSE)
    Output
        A B C
      A 0 1 0
      B 0 1 1
      C 1 0 0

