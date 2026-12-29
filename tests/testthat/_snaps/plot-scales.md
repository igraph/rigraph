# scales are tied to vertex or edge arguments

    Code
      plot(g, edge.color = scale_vertex_color(1:3))
    Condition
      Error in `plot()`:
      ! `scale_vertex_color()` is for vertex arguments, not for `edge.color`.
      i Pass it to one of the `vertex.*` arguments.

---

    Code
      plot(g, vertex.size = scale_edge_width(1:3))
    Condition
      Error in `plot()`:
      ! `scale_edge_width()` is for edge arguments, not for `vertex.size`.
      i Pass it to one of the `edge.*` arguments.

