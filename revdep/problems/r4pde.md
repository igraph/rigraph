# r4pde (0.2.3)

* GitHub: <https://github.com/emdelponte/r4pde>
* Email: <mailto:delponte@ufv.br>
* GitHub mirror: <https://github.com/cran/r4pde>

Run `revdepcheck::revdep_details(, "r4pde")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     > set.seed(123)
     > df <- data.frame(x = sample(1:100, 500, replace = TRUE),
     +                  y = sample(1:100, 500, replace = TRUE),
     +                  i = sample(0:1, 500, replace = TRUE, prob = c(0.7, 0.3)))
     > 
     > # Perform the AFSD
     > result <- AFSD(df)
     Warning in igraph::graph_from_adjacency_matrix(adj_thresholded, mode = "undirected") :
       `graph_from_adjacency_matrix()` counts a loop of an undirected graph twice on
     the diagonal of the adjacency matrix as of igraph 3.0.0; it counted once
     before.
     ℹ Give `loops` to choose: `loops = "twice"` keeps the new behavior, `loops =
       "once"` the earlier one.
     This warning is displayed once per session.
     Error in `igraph::graph_from_adjacency_matrix()`:
     ! The diagonal of `adjmatrix` must be even with `loops = "twice"`.
     ℹ A diagonal entry counts each loop twice. Use `loops = "once"` if it is the
       number of loops.
     Backtrace:
         ▆
      1. └─r4pde::AFSD(df)
      2.   └─igraph::graph_from_adjacency_matrix(adj_thresholded, mode = "undirected")
      3.     └─cli::cli_abort(...)
      4.       └─rlang::abort(...)
     Execution halted
     ```

*   checking tests ... ERROR
     ```
     ...
       
       ══ Failed tests ════════════════════════════════════════════════════════════════
       ── Error ('test-bugfixes.R:7:3'): AFSD summary mean SIF and CIF match the per-focus table ──
       Error in `igraph::graph_from_adjacency_matrix(adj_thresholded, mode = "undirected")`: The diagonal of `adjmatrix` must be even with `loops = "twice"`.
       i A diagonal entry counts each loop twice. Use `loops = "once"` if it is the number of loops.
       Backtrace:
           ▆
        1. └─r4pde::AFSD(df) at test-bugfixes.R:7:3
        2.   └─igraph::graph_from_adjacency_matrix(adj_thresholded, mode = "undirected")
        3.     └─cli::cli_abort(...)
        4.       └─rlang::abort(...)
       ── Error ('test-spatial.R:8:3'): AFSD detects foci structure and returns expected components ──
       Error in `igraph::graph_from_adjacency_matrix(adj_thresholded, mode = "undirected")`: The diagonal of `adjmatrix` must be even with `loops = "twice"`.
       i A diagonal entry counts each loop twice. Use `loops = "once"` if it is the number of loops.
       Backtrace:
           ▆
        1. └─r4pde::AFSD(df) at test-spatial.R:8:3
        2.   └─igraph::graph_from_adjacency_matrix(adj_thresholded, mode = "undirected")
        3.     └─cli::cli_abort(...)
        4.       └─rlang::abort(...)
       
       [ FAIL 2 | WARN 537 | SKIP 2 | PASS 340 ]
       Error:
       ! Test failures.
       Execution halted
     ```

