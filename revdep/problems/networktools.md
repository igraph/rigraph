# networktools (1.6.0)

* GitHub: <https://github.com/paytonjjones/networktools>
* Email: <mailto:paytonjjones@gmail.com>
* GitHub mirror: <https://github.com/cran/networktools>

Run `revdepcheck::revdep_details(, "networktools")` for more info

## Newly broken

*   checking tests ... ERROR
     ```
       Running ‘testthat.R’
     Running the tests in ‘tests/testthat.R’ failed.
     Complete output:
       > library(testthat)
       > library(networktools)
       > 
       > test_check("networktools")
       Saving _problems/test-networktools-7.R
       [ FAIL 1 | WARN 1 | SKIP 0 | PASS 0 ]
       
       ══ Failed tests ════════════════════════════════════════════════════════════════
       ── Error ('test-networktools.R:7:1'): (code run outside of `test_that()`) ──────
       Error in `igraph::graph_from_adjacency_matrix(dep_cor, mode = "undirected")`: The diagonal of `adjmatrix` must be even with `loops = "twice"`.
       ℹ A diagonal entry counts each loop twice. Use `loops = "once"` if it is the
         number of loops.
       Backtrace:
           ▆
        1. └─igraph::graph_from_adjacency_matrix(dep_cor, mode = "undirected") at test-networktools.R:7:1
        2.   └─cli::cli_abort(...)
        3.     └─rlang::abort(...)
       
       [ FAIL 1 | WARN 1 | SKIP 0 | PASS 0 ]
       Error:
       ! Test failures.
       Execution halted
     ```

