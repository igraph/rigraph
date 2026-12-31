# vertices() works

    Code
      make_empty_graph(1, directed = TRUE) + vertices("a", "b", foo = 5:7)
    Condition
      Error:
      ! Can't recycle `name` (size 2) to match `foo` (size 3).

# vertices() errors on duplicate attribute names

    Code
      vertices("a", name = "c", name = "d")
    Condition
      Error in `vertices()`:
      ! Duplicate attribute name in `vertices()`: "name".

---

    Code
      vertices("a", blop = "c", blop = 1)
    Condition
      Error in `vertices()`:
      ! Duplicate attribute name in `vertices()`: "blop".

---

    Code
      make_empty_graph(1, directed = TRUE) + vertices("a", "b", name = "c", name = "d")
    Condition
      Error in `vertices()`:
      ! Duplicate attribute name in `vertices()`: "name".

---

    Code
      vertices(foo = 1, foo = 2, bar = 3, bar = 4)
    Condition
      Error in `vertices()`:
      ! Duplicate attribute names in `vertices()`: "foo" and "bar".

# c() warns once when combining sequences from different graphs

    Code
      vs <- c(V(g)[1:2], V(h)[3])
    Condition
      Warning:
      Combining vertex sequences from different graphs.
      x This will not work in future igraph versions.
    Code
      es <- c(E(g)[1], E(h)[2])
    Condition
      Warning:
      Combining edge sequences from different graphs.
      x This will not work in future igraph versions.

---

    Code
      vs <- c(V(g)[1], V(g_loaded)[2])
    Condition
      Warning:
      Combining vertex sequences from different graphs.
      x This will not work in future igraph versions.

# arithmetic operators name the unsupported operand type

    Code
      g + TRUE
    Condition
      Error:
      ! Cannot add `TRUE` to igraph graph.

---

    Code
      g - TRUE
    Condition
      Error:
      ! Cannot subtract `TRUE` from igraph graph.

---

    Code
      g * "a"
    Condition
      Error:
      ! Cannot multiply igraph graph with a string.

