# multilink (0.1.1)

* GitHub: <https://github.com/aleshing/multilink>
* Email: <mailto:saleshinguendel@gmail.com>
* GitHub mirror: <https://github.com/cran/multilink>

Run `revdepcheck::revdep_details(, "multilink")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     Beginning iteration 500/1000
     Beginning iteration 600/1000
     Beginning iteration 700/1000
     Beginning iteration 800/1000
     Beginning iteration 900/1000
     Beginning iteration 1000/1000
     [1] "Finished sampling in 0.172892093658447 seconds"
     Warning in igraph::graph_from_adjacency_matrix(psm, mode = "undirected") :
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
      1. └─multilink::find_bayes_estimate(...)
      2.   └─igraph::graph_from_adjacency_matrix(psm, mode = "undirected")
      3.     └─cli::cli_abort(...)
      4.       └─rlang::abort(...)
     Execution halted
     ```

## In both

*   checking compilation flags used ... NOTE
     ```
     Compilation used the following non-portable flag(s):
       ‘-Wdate-time’ ‘-Werror=format-security’ ‘-Wformat’
     ```

