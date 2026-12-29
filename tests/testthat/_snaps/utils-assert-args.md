# ensure_igraph() works

    Code
      ensure_igraph(1)
    Condition
      Error in `ensure_igraph()`:
      ! Must provide a graph object (provided wrong object type).

---

    Code
      ensure_igraph(NA)
    Condition
      Error in `ensure_igraph()`:
      ! Must provide a graph object (provided wrong object type).

---

    Code
      ensure_igraph(NULL)
    Condition
      Error in `ensure_igraph()`:
      ! Must provide a graph object (provided `NULL`).

# igraph_match_arg() works

    Code
      cluster_leiden(make_graph("Zachary"), objective_function = "something")
    Condition
      Error in `cluster_leiden()`:
      ! `objective_function` must be one of "cpm", "modularity", or "er", not "something".

# igraph_match_arg() rejects what rlang::arg_match() rejects

    Code
      f("o")
    Condition
      Error in `f()`:
      ! `mode` must be one of "all", "out", "in", or "total", not "o".
      i Did you mean "out"?
    Code
      f("foo")
    Condition
      Error in `f()`:
      ! `mode` must be one of "all", "out", "in", or "total", not "foo".
    Code
      f(c("out", "in"))
    Condition
      Error in `f()`:
      ! `mode` must be one of "all", "out", "in", or "total", not "out".
    Code
      f(NA_character_)
    Condition
      Error in `f()`:
      ! `mode` must be a single string, not a character `NA`.
    Code
      f(1)
    Condition
      Error in `f()`:
      ! `mode` must be one of "all", "out", "in", or "total", not "1".

