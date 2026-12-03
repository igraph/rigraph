# cluster_leiden() still accepts the deprecated resolution_parameter argument

    Code
      res <- cluster_leiden(g, "modularity", resolution_parameter = 1.5)
    Condition
      Warning:
      The `resolution_parameter` argument of `cluster_leiden()` is deprecated as of igraph 2.1.0.
      i Please use the `resolution` argument instead.

# cluster_leiden() routes a positional resolution_parameter through its deprecation

    Code
      res <- cluster_leiden(g, "modularity", NULL, 1.5)
    Condition
      Warning:
      Calling `cluster_leiden()` with positional, abbreviated or renamed arguments was deprecated in igraph 3.0.0.
      i Detected call: cluster_leiden(graph, objective_function, weights, resolution_parameter)
      i Use instead: cluster_leiden(graph, objective_function, weights = , resolution_parameter = )
      Warning:
      The `resolution_parameter` argument of `cluster_leiden()` is deprecated as of igraph 2.1.0.
      i Please use the `resolution` argument instead.

# modularity_matrix no longer accepts a membership argument for compatibility

    Code
      modularity_matrix(karate, membership = rep(1, vcount(karate)))
    Condition
      Error:
      ! The `membership` argument of `modularity_matrix()` is no longer used as of igraph 2.1.0.

# modularity_matrix() covers migrated tail args and positional recovery

    Code
      modularity_matrix(karate, rep(1, vcount(karate)), rep(1, ecount(karate)))
    Condition
      Warning:
      Calling `modularity_matrix()` with positional or abbreviated arguments was deprecated in igraph 3.0.0.
      i Detected call: modularity_matrix(graph, membership, weights)
      i Use instead: modularity_matrix(graph, membership, weights = )
      Error:
      ! The `membership` argument of `modularity_matrix()` is no longer used as of igraph 2.1.0.

