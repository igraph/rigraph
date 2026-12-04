# Argument-signature migrations: scan
# Schema: see tools/migrations/README.md. Regenerate with:
#   Rscript tools/generate-migrations.R

migrations <- list(
  # `...` is passed on to `FUN`, so only the head renames are re-matched.
  local_scan = list(
    old = function(
      graph.us,
      graph.them,
      k,
      FUN,
      weighted,
      mode,
      neighborhoods,
      weights
    ) {},
    new = function(
      graph_us,
      graph_them = NULL,
      k = 1,
      FUN = NULL,
      weighted = FALSE,
      mode = c("out", "in", "all"),
      neighborhoods = NULL,
      weights = NULL,
      ...,
      graph.us = deprecated(),
      graph.them = deprecated()
    ) {},
    passthrough_dots = TRUE,
    when = "3.0.0"
  )
)
