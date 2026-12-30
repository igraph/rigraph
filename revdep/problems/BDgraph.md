# BDgraph (2.76)

* Email: <mailto:a.mohammadi@uva.nl>
* GitHub mirror: <https://github.com/cran/BDgraph>

Run `revdepcheck::revdep_details(, "BDgraph")` for more info

## Newly broken

*   checking tests ... ERROR
     ```
     ...
       +     stopifnot(!igraph::is_directed(plotted), igraph::ecount(plotted) == 1L,
       +               setequal(igraph::as_edgelist(plotted), nodes[2:3]))
       + 
       +     plotted <- capture_graph(fit, mode = "directed")
       +     stopifnot(igraph::is_directed(plotted),
       +               identical(igraph::as_edgelist(plotted), matrix(nodes[2:3], nrow = 1L)))
       + }
       > 
       > check_plot_graph()
       Error:
       ! The `diag` argument of `graph_from_adjacency_matrix()` is deprecated
         as of igraph 3.0.0.
       ℹ Please use the `loops` argument instead.
       Backtrace:
           ▆
        1. └─global check_plot_graph()
        2.   └─capture_graph(graph.sim(graph = adjacency), plotter = plot)
        3.     ├─base (local) plotter(x, layout = layout, ...)
        4.     └─BDgraph::plot.graph(x, layout = layout, ...)
        5.       └─BDgraph:::igraph_for_plot(x, cut = cut, mode = mode, diag = diag)
        6.         └─igraph::graph_from_adjacency_matrix(graph, mode = mode, diag = diag)
        7.           └─lifecycle::deprecate_soft(...)
        8.             └─lifecycle:::deprecate_stop0(msg)
        9.               └─rlang::cnd_signal(...)
       Execution halted
     ```

## In both

*   checking compilation flags used ... NOTE
     ```
     Compilation used the following non-portable flag(s):
       ‘-Wdate-time’ ‘-Werror=format-security’ ‘-Wformat’
     ```

