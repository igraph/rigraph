# GWnorm (1.1.0)

* Email: <mailto:jack.kuipers@bsse.ethz.ch>
* GitHub mirror: <https://github.com/cran/GWnorm>

Run `revdepcheck::revdep_details(, "GWnorm")` for more info

## Newly broken

*   checking tests ... ERROR
     ```
     ...
       > # Learn more about the roles of various files in:
       > # * https://r-pkgs.org/testing-design.html#sec-tests-files-overview
       > # * https://testthat.r-lib.org/articles/special-files.html
       > 
       > library(testthat)
       > library(GWnorm)
       > 
       > test_check("GWnorm")
       Saving _problems/test-I_G_IS-90.R
       [ FAIL 1 | WARN 623 | SKIP 0 | PASS 67 ]
       
       ══ Failed tests ════════════════════════════════════════════════════════════════
       ── Error ('test-I_G_IS.R:90:3'): self-loops and multiple edges are ignored ─────
       Error in `igraph::graph_from_adjacency_matrix(matrix(1, p, p), mode = "max")`: The diagonal of `adjmatrix` must be even with `loops = "twice"`.
       i A diagonal entry counts each loop twice. Use `loops = "once"` if it is the number of loops.
       Backtrace:
           ▆
        1. └─igraph::graph_from_adjacency_matrix(matrix(1, p, p), mode = "max") at test-I_G_IS.R:90:3
        2.   └─cli::cli_abort(...)
        3.     └─rlang::abort(...)
       
       [ FAIL 1 | WARN 623 | SKIP 0 | PASS 67 ]
       Error:
       ! Test failures.
       Execution halted
     ```

## In both

*   checking compilation flags used ... NOTE
     ```
     Compilation used the following non-portable flag(s):
       ‘-Wdate-time’ ‘-Werror=format-security’ ‘-Wformat’
     ```

