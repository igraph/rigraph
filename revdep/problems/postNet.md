# postNet (1.0.0)

* GitHub: <https://github.com/kszkop/postNet>
* Email: <mailto:krzysztof.szkop@gmail.com>
* GitHub mirror: <https://github.com/cran/postNet>

Run `revdepcheck::revdep_details(, "postNet")` for more info

## Newly broken

*   checking tests ... ERROR
     ```
     ...
       Found more than one class "Anota2seqDataSet" in cache; using the first, from namespace 'postNet'
       Also defined by 'anota2seq'
       Found more than one class "Anota2seqDataSet" in cache; using the first, from namespace 'postNet'
       Also defined by 'anota2seq'
       Found more than one class "Anota2seqDataSet" in cache; using the first, from namespace 'postNet'
       Also defined by 'anota2seq'
       found 2 rows with classes: character, character, character, integer, integer, character, character, character, character
       [ FAIL 1 | WARN 6 | SKIP 0 | PASS 522 ]
       
       ══ Failed tests ════════════════════════════════════════════════════════════════
       ── Error ('test-analysis-workflows.R:2108:5'): codonUsage covers additional mouse and message branches ──
       Error: Failed to download 'CCDS.current.txt': bfcadd() failed; see warnings()
       Backtrace:
           ▆
        1. └─postNet::codonUsage(...) at test-analysis-workflows.R:2108:5
        2.   └─postNet:::cached_download(...)
        3.     └─base::tryCatch(...)
        4.       └─base (local) tryCatchList(expr, classes, parentenv, handlers)
        5.         └─base (local) tryCatchOne(expr, names, parentenv, handlers[[1L]])
        6.           └─value[[3L]](cond)
       
       [ FAIL 1 | WARN 6 | SKIP 0 | PASS 522 ]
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

