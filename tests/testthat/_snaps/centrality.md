# `authority_score()` works

    Code
      s3 <- authority_score(g2, options = arpack_defaults)$vector
    Condition
      Warning:
      `authority_score()` was deprecated in igraph 2.1.0.
      i Please use `hits_scores()` instead.
      Warning:
      arpack_defaults was deprecated in igraph 1.6.0.
      i Please use `arpack_defaults()` instead.
      i So the function arpack_defaults(), not an object called arpack_defaults.

# `hub_score()` works

    Code
      s3 <- hub_score(g2, options = arpack_defaults)$vector
    Condition
      Warning:
      `hub_score()` was deprecated in igraph 2.0.3.
      i Please use `hits_scores()` instead.
      Warning:
      arpack_defaults was deprecated in igraph 1.6.0.
      i Please use `arpack_defaults()` instead.
      i So the function arpack_defaults(), not an object called arpack_defaults.

# hits_scores(scale = ) is deprecated but still works

    Code
      res_legacy <- hits_scores(g, scale = FALSE)
    Condition
      Warning:
      The `scale` argument of `hits_scores()` is deprecated as of igraph 3.0.0.
      i Please use the `normalized` argument instead.

---

    Code
      hits_scores(g, normalized = FALSE, scale = FALSE)
    Condition
      Error in `hits_scores()`:
      ! Argument `normalized` of `hits_scores()` was supplied more than once.
      i It was also supplied via its legacy name `scale`.

# subset betweenness rejects duplicate sources and targets

    Code
      betweenness(g, sources = c(1, 1, 2))
    Condition
      Error in `betweenness()`:
      ! `sources` must not contain duplicate vertices, found 1 more than once.

---

    Code
      edge_betweenness(g, targets = c(3, 3))
    Condition
      Error in `edge_betweenness()`:
      ! `targets` must not contain duplicate vertices, found 3 more than once.

---

    Code
      betweenness(g, targets = c("a", "c", "c"))
    Condition
      Error in `betweenness()`:
      ! `targets` must not contain duplicate vertices, found "c" more than once.

# subset betweenness cannot be combined with `cutoff`

    Code
      betweenness(g, sources = 1:2, cutoff = 2)
    Condition
      Error in `betweenness()`:
      ! `cutoff` cannot be combined with `sources` or `targets`.
      i Subset betweenness considers shortest paths of any length.

---

    Code
      edge_betweenness(g, targets = 1:2, cutoff = 0)
    Condition
      Error in `edge_betweenness()`:
      ! `cutoff` cannot be combined with `sources` or `targets`.
      i Subset betweenness considers shortest paths of any length.

---

    Code
      betweenness(g, sources = 1:2, cutoff = NA)
    Condition
      Error in `betweenness()`:
      ! `cutoff` must be a single number, not `NA`.

---

    Code
      edge_betweenness(g, sources = 1:2, cutoff = c(-1, -1))
    Condition
      Error in `edge_betweenness()`:
      ! `cutoff` must be a single number, not a double vector.

# eigen_centrality() defunct scale argument

    Code
      invisible(eigen_centrality(g, scale = TRUE))
    Condition
      Error:
      ! The `scale` argument of `eigen_centrality()` was deprecated in igraph 2.1.1 and is now defunct.
      i eigen_centrality() will always behave as if scale=TRUE were used.

---

    Code
      invisible(eigen_centrality(g, scale = FALSE))
    Condition
      Error:
      ! The `scale` argument of `eigen_centrality()` always as if TRUE as of igraph 2.1.1.
      i Normalization is always performed

# arpack() errors well

    Code
      arpack(f, options = list(nev = 2, ncv = 4), sym = TRUE)
    Condition
      Error in `arpack()`:
      ! N must be positive. ARPACK error
      Source: <file>:<line>

---

    Code
      arpack(f, options = list(unknown_thing1 = 2, unknown_thing2 = 4), sym = TRUE)
    Condition
      Error in `arpack()`:
      ! Can't use unkown ARPACK options: unknown_thing1, unknown_thing2

# page_rank(algo = ) is deprecated but still works

    Code
      res_legacy <- page_rank(star, algo = "prpack")
    Condition
      Warning:
      Calling `page_rank()` with positional, abbreviated or renamed arguments was deprecated in igraph 3.0.0.
      i Detected call: page_rank(graph, algo = )
      i Use instead: page_rank(graph, algorithm = )

# closeness(vids = ) is deprecated but still works

    Code
      res_legacy <- closeness(g, vids = 1:3)
    Condition
      Warning:
      The `vids` argument of `closeness()` is deprecated as of igraph 3.0.0.
      i Please use the `vertices` argument instead.

# eigen_centrality() takes `mode`; `directed` maps onto it (#3146)

    Code
      eigen_centrality(g, mode = "out", directed = TRUE)
    Condition
      Error in `eigen_centrality()`:
      ! Supply only one of `mode` and `directed` to `eigen_centrality()`.
    Code
      eigen_centrality(g, directed = NA)
    Condition
      Error in `eigen_centrality()`:
      ! `directed` must be `TRUE` or `FALSE`.

