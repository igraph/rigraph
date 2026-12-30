# [ refuses a non-numeric or missing edge attribute

    Code
      g[1, 2, attr = "label"]
    Condition
      Error in `g[1, 2, attr = "label"]`:
      ! Edge attribute "label" must be numeric or logical to index the adjacency matrix.
    Code
      g[from = 1, to = 3, attr = "label"]
    Condition
      Error in `g[from = 1, to = 3, attr = "label"]`:
      ! Edge attribute "label" must be numeric or logical to index the adjacency matrix.
    Code
      g[1, 2, attr = "foo"]
    Condition
      Error in `g[1, 2, attr = "foo"]`:
      ! The graph has no edge attribute "foo".

