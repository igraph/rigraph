# DiffCorr (0.4.5)

* Email: <mailto:afukushima@gmail.com>
* GitHub mirror: <https://github.com/cran/DiffCorr>

Run `revdepcheck::revdep_details(, "DiffCorr")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     > library(igraph)
     > mat <- matrix(runif(100), nr=10)
     > rownames(mat) <- as.character(1:10)
     > generate_g(mat)
     Warning in graph_from_adjacency_matrix((data.cor >= cor.thr | data.cor <  :
       `graph_from_adjacency_matrix()` counts a loop of an undirected graph twice on
     the diagonal of the adjacency matrix as of igraph 3.0.0; it counted once
     before.
     ℹ Give `loops` to choose: `loops = "twice"` keeps the new behavior, `loops =
       "once"` the earlier one.
     This warning is displayed once per session.
     Error in `graph_from_adjacency_matrix()`:
     ! The diagonal of `adjmatrix` must be even with `loops = "twice"`.
     ℹ A diagonal entry counts each loop twice. Use `loops = "once"` if it is the
       number of loops.
     Backtrace:
         ▆
      1. └─DiffCorr::generate_g(mat)
      2.   ├─igraph::simplify(...)
      3.   │ └─igraph:::simplify_impl(...)
      4.   │   └─igraph:::ensure_igraph(graph)
      5.   └─igraph::graph_from_adjacency_matrix((data.cor >= cor.thr | data.cor < -cor.thr), mode = "undirected")
      6.     └─cli::cli_abort(...)
      7.       └─rlang::abort(...)
     Execution halted
     ```

*   checking tests ... ERROR
     ```
     ...
        1. └─DiffCorr::generate_g(mat) at test-DiffCorr.R:79:5
        2.   ├─igraph::simplify(...)
        3.   │ └─igraph:::simplify_impl(...)
        4.   │   └─igraph:::ensure_igraph(graph)
        5.   └─igraph::graph_from_adjacency_matrix((data.cor >= cor.thr | data.cor < -cor.thr), mode = "undirected")
        6.     └─cli::cli_abort(...)
        7.       └─rlang::abort(...)
       ── Error ('test-DiffCorr.R:88:5'): get.eigen.molecule.graph() ──────────────────
       Error in `graph_from_adjacency_matrix((data.cor >= cor.thr | data.cor < -cor.thr), mode = "undirected")`: The diagonal of `adjmatrix` must be even with `loops = "twice"`.
       i A diagonal entry counts each loop twice. Use `loops = "once"` if it is the number of loops.
       Backtrace:
           ▆
        1. └─DiffCorr::get.eigen.molecule.graph(res1) at test-DiffCorr.R:88:5
        2.   └─DiffCorr::generate_g(mat)
        3.     ├─igraph::simplify(...)
        4.     │ └─igraph:::simplify_impl(...)
        5.     │   └─igraph:::ensure_igraph(graph)
        6.     └─igraph::graph_from_adjacency_matrix((data.cor >= cor.thr | data.cor < -cor.thr), mode = "undirected")
        7.       └─cli::cli_abort(...)
        8.         └─rlang::abort(...)
       
       [ FAIL 2 | WARN 1 | SKIP 0 | PASS 45 ]
       Error:
       ! Test failures.
       Execution halted
     ```

*   checking re-building of vignette outputs ... ERROR
     ```
     ...
     ! The diagonal of `adjmatrix` must be even with `loops = "twice"`.
     ℹ A diagonal entry counts each loop twice. Use `loops = "once"` if it is the
       number of loops.
     ---
     Backtrace:
         ▆
      1. └─DiffCorr::get.eigen.molecule.graph(res1)
      2.   └─DiffCorr::generate_g(mat)
      3.     ├─igraph::simplify(...)
      4.     │ └─igraph:::simplify_impl(...)
      5.     │   └─igraph:::ensure_igraph(graph)
      6.     └─igraph::graph_from_adjacency_matrix((data.cor >= cor.thr | data.cor < -cor.thr), mode = "undirected")
     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     
     Error: processing vignette 'DiffCorr.Rmd' failed with diagnostics:
     The diagonal of `adjmatrix` must be even with `loops = "twice"`.
     ℹ A diagonal entry counts each loop twice. Use `loops = "once"` if it is the
       number of loops.
     --- failed re-building ‘DiffCorr.Rmd’
     
     SUMMARY: processing the following file failed:
       ‘DiffCorr.Rmd’
     
     Error: Vignette re-building failed.
     Execution halted
     ```

