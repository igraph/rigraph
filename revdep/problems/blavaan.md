# blavaan (0.6-1)

* GitHub: <https://github.com/ecmerkle/blavaan>
* Email: <mailto:merklee@missouri.edu>
* GitHub mirror: <https://github.com/cran/blavaan>

Run `revdepcheck::revdep_details(, "blavaan")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     ! The diagonal of `adjmatrix` must be even with `loops = "twice"`.
     ℹ A diagonal entry counts each loop twice. Use `loops = "once"` if it is the
       number of loops.
     ---
     Backtrace:
          ▆
       1. ├─blavaan::bcfa(...)
       2. │ └─base::eval(mc, parent.frame())
       3. │   └─base::eval(mc, parent.frame())
       4. └─blavaan::blavaan(...)
       5.   ├─base::try(...)
       6.   │ └─base::tryCatch(...)
       7.   │   └─base (local) tryCatchList(expr, classes, parentenv, handlers)
       8.   │     └─base (local) tryCatchOne(expr, names, parentenv, handlers[[1L]])
       9.   │       └─base (local) doTryCatch(return(expr), name, parentenv, handler)
      10.   └─blavaan:::lav2stanmarg(...)
      11.     └─blavaan:::block_cov(...)
      12.       └─base::lapply(freemats, function(x) blkdiag(x, cons, dosam, doblocks))
      13.         └─blavaan (local) FUN(X[[i]], ...)
      14.           └─blavaan:::blkdiag(x, cons, dosam, doblocks)
      15.             └─igraph::graph_from_adjacency_matrix((mat != 0) * 1, mode = "undirected")
     Error in blavaan(HS.model, data = HolzingerSwineford1939, n.chains = 2,  : 
       blavaan ERROR: problem with translation from lavaan to MCMC syntax.
     Calls: bcfa -> eval -> eval -> blavaan
     Execution halted
     ```

## In both

*   checking compilation flags used ... NOTE
     ```
     Compilation used the following non-portable flag(s):
       ‘-Wdate-time’ ‘-Werror=format-security’ ‘-Wformat’
     ```

