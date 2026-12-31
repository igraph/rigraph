# dendrogram converters reject cluster_leading_eigen() results

    Code
      as.dendrogram(lec)
    Condition
      Error in `as.dendrogram()`:
      ! Can't build a dendrogram from a leading eigenvector community structure.
      i Its merges join communities, not vertices.
      i Use `membership()` or `cut_at()` instead.

# dendrogram converters give a clear error for a single vertex

    Code
      as.dendrogram(fg)
    Condition
      Error in `as.dendrogram()`:
      ! Can't build a dendrogram from a graph with fewer than two vertices.

# cluster_leiden() rejects the defunct resolution_parameter argument

    Code
      cluster_leiden(g, "modularity", resolution_parameter = 1.5)
    Condition
      Error:
      ! The `resolution_parameter` argument of `cluster_leiden()` was deprecated in igraph 2.1.0 and is now defunct.
      i Please use the `resolution` argument instead.

# cluster_leiden() warns when CPM is used without a resolution

    Code
      res <- cluster_leiden(karate)
    Condition
      Warning:
      `resolution` was not given, but the default of 1 is not a good starting point for the CPM objective function.
      i Pass it explicitly, for example the weighted density of the graph, see `edge_density()`.

# cluster_leiden() errors

    Code
      cluster_leiden(karate, "modularity")
    Condition
      Error in `community_leiden_simple_impl()`:
      ! Edge weights must not be negative for Leiden community detection with modularity objective function, got -1. Invalid value
      Source: <file>:<line>

---

    Code
      cluster_leiden(karate, "ER", weights = NA, vertex_weights = degree(karate))
    Condition
      Error in `cluster_leiden()`:
      ! The ER objective function cannot be used with custom vertex weights.

---

    Code
      cluster_leiden(karate, "CPM", resolution = 0.1, vertex_in_weights = degree(
        karate))
    Condition
      Error in `cluster_leiden()`:
      ! `vertex_in_weights` can only be used together with `vertex_weights`.

---

    Code
      cluster_leiden(karate, "modularity", vertex_weights = c(NA, 2:34))
    Condition
      Error in `cluster_leiden()`:
      ! Vertex weights must not be infinite or NaN.

---

    Code
      cluster_leiden(karate, "modularity", weights = c(NA, 2:78), vertex_weights = 1:
        34)
    Condition
      Error in `cluster_leiden()`:
      ! Edge weights must not be infinite or NaN.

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

