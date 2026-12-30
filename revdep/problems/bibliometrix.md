# bibliometrix (5.6.0)

* GitHub: <https://github.com/massimoaria/bibliometrix>
* Email: <mailto:aria@unina.it>
* GitHub mirror: <https://github.com/cran/bibliometrix>

Run `revdepcheck::revdep_details(, "bibliometrix")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     > 
     > NetMatrix <- biblioNetwork(scientometrics,
     +   analysis = "co-citation",
     +   network = "references", sep = ";"
     + )
     > 
     > net <- networkPlot(NetMatrix, n = 30, type = "kamada", Title = "Co-Citation", labelsize = 0.5)
     Warning in graph_from_adjacency_matrix(NetMatrix, mode = "undirected", weighted = weighted) :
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
      1. └─bibliometrix::networkPlot(...)
      2.   └─igraph::graph_from_adjacency_matrix(NetMatrix, mode = "undirected", weighted = weighted)
      3.     └─cli::cli_abort(...)
      4.       └─rlang::abort(...)
     Execution halted
     ```

*   checking tests ... ERROR
     ```
     ...
            ▆
         1. ├─testthat::expect_error(...) at test-network.R:237:3
         2. │ └─testthat:::expect_condition_matching_(...)
         3. │   └─testthat:::quasi_capture(...)
         4. │     ├─testthat (local) .capture(...)
         5. │     │ └─base::withCallingHandlers(...)
         6. │     └─rlang::eval_bare(quo_get_expr(.quo), quo_get_env(.quo))
         7. └─bibliometrix::networkPlot(...)
         8.   └─igraph::graph_from_adjacency_matrix(NetMatrix, mode = "undirected", weighted = weighted)
         9.     └─cli::cli_abort(...)
        10.       └─rlang::abort(...)
       ── Error ('test-network.R:358:5'): networkPlot degree counts off-diagonal co-occurrences, not the diagonal ──
       Error in `graph_from_adjacency_matrix(NetMatrix, mode = "undirected", weighted = weighted)`: The diagonal of `adjmatrix` must be even with `loops = "twice"`.
       i A diagonal entry counts each loop twice. Use `loops = "once"` if it is the number of loops.
       Backtrace:
           ▆
        1. └─bibliometrix::networkPlot(...) at test-network.R:358:5
        2.   └─igraph::graph_from_adjacency_matrix(NetMatrix, mode = "undirected", weighted = weighted)
        3.     └─cli::cli_abort(...)
        4.       └─rlang::abort(...)
       
       [ FAIL 3 | WARN 6 | SKIP 35 | PASS 857 ]
       Error:
       ! Test failures.
       Execution halted
     ```

