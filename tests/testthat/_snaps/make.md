# make_graph() warning for legacy matrices

    Code
      . <- make_graph(t(cbind(1, 2:4)), directed = TRUE)
    Condition
      Warning:
      The `edges` argument of `make_graph()` should be an n times 2 matrix with one edge per row as of igraph 3.0.0.
      i It is read column by column for now. Transpose the matrix with t(), or pass a data frame with two columns.

# error messages are proper

    Code
      make_()
    Condition
      Error in `.extract_constructor_and_modifiers()`:
      ! Don't know how to make_, nothing given
    Code
      make_(1:10)
    Condition
      Error in `.extract_constructor_and_modifiers()`:
      ! Don't know how to make_, nothing given
    Code
      sample_()
    Condition
      Error in `.extract_constructor_and_modifiers()`:
      ! Don't know how to sample_, nothing given
    Code
      sample_(1:10)
    Condition
      Error in `.extract_constructor_and_modifiers()`:
      ! Don't know how to sample_, nothing given
    Code
      sample_(directed_graph(), directed_graph())
    Condition
      Error in `.extract_constructor_and_modifiers()`:
      ! Don't know how to sample_, multiple constructors given

# graph_from_literal() and simple undirected graphs

    Code
      graph_from_literal(A - B)
    Output
      IGRAPH UN-- 2 1 -- 
      + attr: name (v/c)
      + edge (vertex names):
      [1] A--B
    Code
      graph_from_literal(A - B - C)
    Output
      IGRAPH UN-- 3 2 -- 
      + attr: name (v/c)
      + edges (vertex names):
      [1] A--B B--C
    Code
      graph_from_literal(A - B - C - A)
    Output
      IGRAPH UN-- 3 3 -- 
      + attr: name (v/c)
      + edges (vertex names):
      [1] A--B B--C A--C

# graph_from_literal() and undirected explosion

    Code
      graph_from_literal(A:B:C - D:E, B:D - C:E)
    Output
      IGRAPH UN-- 5 8 -- 
      + attr: name (v/c)
      + edges (vertex names):
      [1] A--D A--E B--C B--D B--E C--D C--E D--E
    Code
      graph_from_literal(A:B:C - D:E - F:G:H - I - J:K:L:M)
    Output
      IGRAPH UN-- 13 19 -- 
      + attr: name (v/c)
      + edges (vertex names):
       [1] A--D A--E B--D B--E C--D C--E D--F D--G D--H E--F E--G E--H F--I G--I H--I
      [16] I--J I--K I--L I--M

# graph_from_literal() and simple directed graphs

    Code
      graph_from_literal(A - +B)
    Output
      IGRAPH DN-- 2 1 -- 
      + attr: name (v/c)
      + edge (vertex names):
      [1] A->B
    Code
      graph_from_literal(A - +B - +C)
    Output
      IGRAPH DN-- 3 2 -- 
      + attr: name (v/c)
      + edges (vertex names):
      [1] A->B B->C
    Code
      graph_from_literal(A - +B - +C - +A)
    Output
      IGRAPH DN-- 3 3 -- 
      + attr: name (v/c)
      + edges (vertex names):
      [1] A->B B->C C->A
    Code
      graph_from_literal(A - +B + -C - +A)
    Output
      IGRAPH DN-- 3 3 -- 
      + attr: name (v/c)
      + edges (vertex names):
      [1] A->B C->B C->A

# graph_from_literal() and directed explosion

    Code
      graph_from_literal(A:B:C - +D:E, B:D + -C:E)
    Output
      IGRAPH DN-- 5 9 -- 
      + attr: name (v/c)
      + edges (vertex names):
      [1] A->D A->E B->D B->E C->B C->D C->E E->B E->D
    Code
      graph_from_literal(A:B:C - +D:E + -F:G:H - +I + -J:K:L:M)
    Output
      IGRAPH DN-- 13 19 -- 
      + attr: name (v/c)
      + edges (vertex names):
       [1] A->D A->E B->D B->E C->D C->E F->D G->D H->D F->E G->E H->E F->I G->I H->I
      [16] J->I K->I L->I M->I

# graph_from_literal(simplify = FALSE)

    Code
      graph_from_literal(1 - 1, 1 - 2, 1 - 2)
    Output
      IGRAPH UN-- 2 1 -- 
      + attr: name (v/c)
      + edge (vertex names):
      [1] 1--2
    Code
      graph_from_literal(1 - 1, 1 - 2, 1 - 2, simplify = FALSE)
    Output
      IGRAPH UN-- 2 3 -- 
      + attr: name (v/c)
      + edges (vertex names):
      [1] 1--1 1--2 1--2

# make_graph() rejects unknown extra arguments for numeric edges (#2790)

    Code
      make_graph(c(1, 2), foo = 1)
    Condition
      Error in `make_graph()`:
      ! Unexpected argument passed to `make_graph()`: `foo`.
    Code
      make_graph(c(1, 2), 3, TRUE, 4)
    Condition
      Error in `make_graph()`:
      ! Too many arguments passed to `make_graph()`.
    Code
      make_graph(c(1, 2), 3, n = 3)
    Condition
      Error in `make_graph()`:
      ! `n` of `make_graph()` was supplied more than once.

# make_empty_graph gives an error for invalid arguments

    Code
      make_empty_graph(NULL)
    Condition
      Error in `make_empty_graph()`:
      ! `n` must be numeric, not NULL.

---

    Code
      make_empty_graph("spam")
    Condition
      Error in `make_empty_graph()`:
      ! `n` must be numeric, not a string.

---

    Code
      make_empty_graph(10, directed = "spam")
    Condition
      Error in `make_empty_graph()`:
      ! `directed` must be a logical, not a string.

# a defaulted directedness in constructors warns about the coming change (#519)

    Code
      . <- make_tree(7)
    Condition
      Warning:
      Relying on the default `mode = "out"` of `make_tree()` was deprecated in igraph 3.0.0.
      i The default will change to `mode = "undirected"` in a future version.
      i Pass `mode = "out"` to keep the current behavior.
    Code
      . <- make_graph(c(1, 2))
    Condition
      Warning:
      Relying on the default `directed = TRUE` of `make_graph()` was deprecated in igraph 3.0.0.
      i The default will change to `directed = FALSE` in a future version.
      i Pass `directed = TRUE` to keep the current behavior.

# constructor modifiers reject unnamed attributes

    Code
      make_(ring(3), with_vertex_("a"))
    Condition
      Error in `make_()`:
      ! All arguments of `with_vertex_()` must be named.

---

    Code
      sample_(gnp(3, 0), with_edge_(1, weight = 2))
    Condition
      Error in `sample_()`:
      ! All arguments of `with_edge_()` must be named.

