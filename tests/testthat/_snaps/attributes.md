# handle_vertex_type_arg validates and converts the type attribute

    Code
      handle_vertex_type_arg(NULL, g)
    Condition
      Warning:
      The `type` vertex attribute is not logical; converting to logical.
    Output
      [1]  TRUE FALSE  TRUE FALSE

---

    Code
      handle_vertex_type_arg(NULL, g)
    Condition
      Error in `handle_vertex_type_arg()`:
      ! The `type` vertex attribute is not logical and could not be converted to logical. Please set it to a logical vector.

---

    Code
      handle_vertex_type_arg(NULL, g)
    Condition
      Error in `handle_vertex_type_arg()`:
      ! The `type` vertex attribute contains "NA" values, which are not allowed.

---

    Code
      handle_vertex_type_arg(NULL, g)
    Condition
      Error in `handle_vertex_type_arg()`:
      ! The `type` vertex attribute is not logical and could not be converted to logical. Please set it to a logical vector.

---

    Code
      handle_vertex_type_arg(NULL, make_ring(4), required = TRUE)
    Condition
      Error in `handle_vertex_type_arg()`:
      ! Not a bipartite graph, supply `types` argument or add a vertex attribute named `type`.

# with_vertex_

    Code
      make_(from_literal(A - A:B:C, B - A:B:C), with_vertex_(color = 1:2))
    Condition
      Error in `make_()`:
      ! Length of new attribute value must be 1 or 3, the number of target vertices, not 2.

# with_edge_

    Code
      make_(from_literal(A - A:B:C, B - A:B:C), with_edge_(color = 1:2))
    Condition
      Error in `make_()`:
      ! Length of new attribute value must be 1 or 3, the number of target edges, not 2.

# error messages work

    Code
      set_vertex_attr(g, "test", value = c(1, 2))
    Condition
      Error in `set_vertex_attr()`:
      ! Length of new attribute value must be 1 or 5, the number of target vertices, not 2.

---

    Code
      set_edge_attr(g, "test", value = c(1, 2))
    Condition
      Error in `set_edge_attr()`:
      ! Length of new attribute value must be 1 or 10, the number of target edges, not 2.

---

    Code
      delete_graph_attr(g, "a")
    Condition
      Error in `delete_graph_attr()`:
      ! No graph attribute `a` found.

---

    Code
      delete_vertex_attr(g, "a")
    Condition
      Error in `delete_vertex_attr()`:
      ! No vertex attribute `a` found.

---

    Code
      delete_edge_attr(g, "a")
    Condition
      Error in `delete_edge_attr()`:
      ! No edge attribute `a` found.

---

    Code
      assert_named_list("a")
    Condition
      Error in `assert_named_list()`:
      ! `value` must be a named list with unique names

---

    Code
      assert_named_list(list("a", "b"))
    Condition
      Error in `assert_named_list()`:
      ! `value` must be a named list with unique names

# good error message when not using character

    Code
      set_graph_attr(ring, 1, 1)
    Condition
      Error in `set_graph_attr()`:
      ! `name` must be a single string, not the number 1.

# duplicated vertex names are handled correctly

    Code
      add_vertices(g, nv = 2, attr = list(name = c("A", "B")))
    Condition
      Error in `i_set_vertex_attr()`:
      ! Vertex names already exist: A, B

---

    Code
      set_vertex_attr(g, "name", 2:3, "C")
    Condition
      Error in `i_set_vertex_attr()`:
      ! Cannot set vertex attribute `name` to a single value (C) for multiple vertices because it results in duplicate names.

# set_vertex_attrs() works

    Code
      set_vertex_attrs(g)
    Condition
      Error in `set_vertex_attrs()`:
      ! All arguments in `...` must be named.

# attribute accessors with `index = ` are deprecated but still work

    Code
      res <- vertex_attr(g, "name", index = 2:3)
    Condition
      Warning:
      The `index` argument of `vertex_attr()` is deprecated as of igraph 3.0.0.
      i Please use the `vertices` argument instead.

---

    Code
      vertex_attr(g, "name", vertices = 1, index = 2)
    Condition
      Error in `vertex_attr()`:
      ! Argument `vertices` of `vertex_attr()` was supplied more than once.
      i It was also supplied via its legacy name `index`.

