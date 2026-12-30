# scales are tied to vertex or edge arguments

    Code
      plot(g, edge.color = vertex_color_scale(1:3))
    Condition
      Error in `plot()`:
      ! `vertex_color_scale()` is for vertex arguments, not for `edge.color`.
      i Pass it to one of the `vertex.*` arguments.

---

    Code
      plot(g, vertex.size = edge_width_scale(1:3))
    Condition
      Error in `plot()`:
      ! `edge_width_scale()` is for edge arguments, not for `vertex.size`.
      i Pass it to one of the `edge.*` arguments.

