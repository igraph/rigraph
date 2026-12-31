# Argument-signature migrations: bipartite-degseq
# Schema: see tools/migrations/README.md. Regenerate with:
#   Rscript tools/generate-migrations.R

migrations <- list(
  bipartite_projection = list(
    old = function(
      graph,
      types,
      multiplicity,
      probe1,
      which,
      remove.type = remove_type
    ) {},
    new = function(
      graph,
      types = NULL,
      ...,
      multiplicity = TRUE,
      probe1 = NULL,
      which = c("both", "true", "false"),
      remove_type = TRUE
    ) {},
    when = "3.0.0"
  ),

  is_graphical = list(
    old = function(out.deg, in.deg, allowed.edge.types = allowed_edge_types) {},
    new = function(
      out_deg,
      in_deg = NULL,
      ...,
      allowed_edge_types = c("simple", "loops", "multi", "all"),
      out.deg = deprecated(),
      in.deg = deprecated()
    ) {},
    when = "3.0.0"
  ),

  is_degseq = list(
    old = function(out.deg, in.deg) {},
    new = function(
      out_deg,
      in_deg = NULL,
      out.deg = deprecated(),
      in.deg = deprecated()
    ) {},
    when = "3.0.0"
  )
)
