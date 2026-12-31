# Argument-signature migrations: fit
# Schema: see tools/migrations/README.md. Regenerate with:
#   Rscript tools/generate-migrations.R

migrations <- list(
  # `...` is passed on to the old implementation, so only the head renames
  # are re-matched.
  fit_power_law = list(
    old = function(
      x,
      xmin,
      start,
      force.continuous,
      implementation,
      p.value,
      p.precision
    ) {},
    new = function(
      x,
      xmin = NULL,
      start = 2,
      force_continuous = FALSE,
      algorithm = c("plfit", "R.mle"),
      p_value = FALSE,
      p_precision = NULL,
      ...,
      force.continuous = deprecated(),
      p.value = deprecated(),
      p.precision = deprecated(),
      implementation = deprecated()
    ) {},
    passthrough_dots = TRUE,
    when = "3.0.0"
  )
)
