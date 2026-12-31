# Argument-signature migrations: centrality
# Schema: see tools/migrations/README.md. Regenerate with:
#   Rscript tools/generate-migrations.R

migrations <- list(
  alpha_centrality = list(
    old = function(graph, nodes, alpha, loops, exo, weights, tol, sparse) {},
    new = function(
      graph,
      vertices = NULL,
      ...,
      alpha = 1,
      loops = FALSE,
      exo = 1,
      weights = NULL,
      tol = 1e-7,
      sparse = TRUE,
      nodes = deprecated()
    ) {},
    when = "3.0.0"
  ),

  betweenness = list(
    old = function(graph, v, directed, weights, normalized, cutoff) {},
    new = function(
      graph,
      vertices = NULL,
      ...,
      directed = TRUE,
      weights = NULL,
      normalized = FALSE,
      cutoff = -1,
      sources = NULL,
      targets = NULL,
      v = deprecated()
    ) {},
    when = "3.0.0"
  ),

  closeness = list(
    old = function(graph, vids, mode, weights, normalized, cutoff) {},
    new = function(
      graph,
      vertices = NULL,
      ...,
      mode = c("out", "in", "all", "total"),
      weights = NULL,
      normalized = FALSE,
      cutoff = -1,
      vids = deprecated()
    ) {},
    when = "3.0.0"
  ),

  diversity = list(
    old = function(graph, weights, vids = vertices) {},
    new = function(
      graph,
      ...,
      weights = NULL,
      vertices = NULL
    ) {},
    when = "3.0.0"
  ),

  edge_betweenness = list(
    old = function(graph, e, directed, weights, cutoff) {},
    new = function(
      graph,
      edges = NULL,
      ...,
      directed = TRUE,
      weights = NULL,
      normalized = FALSE,
      cutoff = -1,
      sources = NULL,
      targets = NULL,
      e = deprecated()
    ) {},
    when = "3.0.0"
  ),

  eigen_centrality = list(
    old = function(graph, directed, scale, weights, options) {},
    new = function(
      graph,
      ...,
      mode = c("all", "out", "in", "total"),
      weights = NULL,
      options = NULL,
      directed = deprecated(),
      scale = deprecated()
    ) {},
    when = "3.0.0"
  ),

  harmonic_centrality = list(
    old = function(graph, vids, mode, weights, normalized, cutoff) {},
    new = function(
      graph,
      vertices = NULL,
      ...,
      mode = c("out", "in", "all", "total"),
      weights = NULL,
      normalized = FALSE,
      cutoff = -1,
      vids = deprecated()
    ) {},
    when = "3.0.0"
  ),

  page_rank = list(
    old = function(
      graph,
      algo = algorithm,
      vids = vertices,
      directed,
      damping,
      personalized,
      weights,
      options
    ) {},
    new = function(
      graph,
      ...,
      algorithm = c("prpack", "arpack"),
      vertices = NULL,
      directed = TRUE,
      damping = 0.85,
      personalized = NULL,
      weights = NULL,
      options = NULL
    ) {},
    when = "3.0.0"
  ),

  power_centrality = list(
    old = function(
      graph,
      nodes,
      loops,
      exponent,
      rescale = normalized,
      tol,
      sparse,
      weights
    ) {},
    new = function(
      graph,
      vertices = NULL,
      ...,
      loops = FALSE,
      exponent = 1,
      normalized = FALSE,
      tol = 1e-7,
      sparse = TRUE,
      weights = NULL,
      nodes = deprecated()
    ) {},
    when = "3.0.0"
  ),

  strength = list(
    old = function(graph, vids, mode, loops, weights) {},
    new = function(
      graph,
      vertices = NULL,
      ...,
      mode = c("all", "out", "in", "total"),
      loops = TRUE,
      weights = NULL,
      vids = deprecated()
    ) {},
    when = "3.0.0"
  ),

  subgraph_centrality = list(
    old = function(graph, diag) {},
    new = function(
      graph,
      ...,
      weights = NA,
      diag = FALSE
    ) {},
    when = "3.0.0"
  )
)
