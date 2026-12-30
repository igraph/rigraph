# graphlet_proj() rejects invalid vertices in `cliques` before reaching C

    Code
      graphlet_proj(g, cliques = list(c(1, 2, 99)))
    Condition
      Error in `graphlet_proj()`:
      ! Element 1 of `cliques` contains invalid vertices.
      i Vertex IDs must be whole numbers between 1 and 5, and vertex names must exist in the graph.

---

    Code
      graphlet_proj(g, cliques = list(1:3, c(1, 2, 6)))
    Condition
      Error in `graphlet_proj()`:
      ! Element 2 of `cliques` contains invalid vertices.
      i Vertex IDs must be whole numbers between 1 and 5, and vertex names must exist in the graph.

---

    Code
      graphlet_proj(g, cliques = list(c(0, 1, 2)))
    Condition
      Error in `graphlet_proj()`:
      ! Element 1 of `cliques` contains invalid vertices.
      i Vertex IDs must be whole numbers between 1 and 5, and vertex names must exist in the graph.

---

    Code
      graphlet_proj(g, cliques = list(c(1, 2, NA)))
    Condition
      Error in `graphlet_proj()`:
      ! Element 1 of `cliques` contains invalid vertices.
      i Vertex IDs must be whole numbers between 1 and 5, and vertex names must exist in the graph.

---

    Code
      graphlet_proj(g, cliques = list(c(-1, 2, 3)))
    Condition
      Error in `graphlet_proj()`:
      ! Element 1 of `cliques` contains invalid vertices.
      i Vertex IDs must be whole numbers between 1 and 5, and vertex names must exist in the graph.

---

    Code
      graphlet_proj(g, cliques = list(c(1, 2, 2.5)))
    Condition
      Error in `graphlet_proj()`:
      ! Element 1 of `cliques` contains invalid vertices.
      i Vertex IDs must be whole numbers between 1 and 5, and vertex names must exist in the graph.

---

    Code
      graphlet_proj(g, cliques = list(c("a", "b")))
    Condition
      Error in `graphlet_proj()`:
      ! Element 1 of `cliques` contains invalid vertices.
      i Vertex IDs must be whole numbers between 1 and 5, and vertex names must exist in the graph.

---

    Code
      graphlet_proj(g, cliques = list(list(1, 2)))
    Condition
      Error in `graphlet_proj()`:
      ! Element 1 of `cliques` must be a vector of vertex IDs or names, not a list.

---

    Code
      graphlet_proj(g, cliques = 1:3)
    Condition
      Error in `graphlet_proj()`:
      ! `cliques` must be a list of vertex sets, not an integer vector.

# graphlet_proj() rejects `cliques = NULL`

    Code
      graphlet_proj(g, cliques = NULL)
    Condition
      Error in `graphlet_proj()`:
      ! `cliques` must be a list of vertex sets, not NULL.

# graphlet_proj() rejects a vertex sequence from another graph

    Code
      graphlet_proj(g, cliques = list(V(g2)[1:3]))
    Condition
      Error in `graphlet_proj()`:
      ! Element 1 of `cliques` is a vertex sequence from another graph.

