# Argument-signature migrations: attributes
# Schema: see tools/migrations/README.md. Regenerate with:
#   Rscript tools/generate-migrations.R

migrations <- list(
  # `index` became `vertices`/`edges` in its slot. A legacy call naming
  # `index` and passing the value positionally,
  # `set_vertex_attr(g, "x", index = i, v)`, keeps giving `v` to `value`.
  set_vertex_attr = list(
    old = function(graph, name, index, value) {},
    new = function(
      graph,
      name,
      vertices = NULL,
      value,
      index = deprecated()
    ) {},
    when = "3.0.0"
  ),
  set_edge_attr = list(
    old = function(graph, name, index, value) {},
    new = function(graph, name, edges = NULL, value, index = deprecated()) {},
    when = "3.0.0"
  ),
  `vertex_attr<-` = list(
    old = function(graph, name, index, value) {},
    new = function(
      graph,
      name,
      vertices = NULL,
      index = deprecated(),
      value
    ) {},
    when = "3.0.0"
  ),
  `edge_attr<-` = list(
    old = function(graph, name, index, value) {},
    new = function(graph, name, edges = NULL, index = deprecated(), value) {},
    when = "3.0.0"
  )
)
