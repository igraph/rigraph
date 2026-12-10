# glymotif (1.0.1)

* GitHub: <https://github.com/glycoverse/glymotif>
* Email: <mailto:23110220018@m.fudan.edu.cn>
* GitHub mirror: <https://github.com/cran/glymotif>

Run `revdepcheck::revdep_details(, "glymotif")` for more info

## Newly broken

*   checking tests ... ERROR
     ```
     ...
       Saving _problems/test-igraph-utils-89.R
       Saving _problems/test-igraph-utils-90.R
       [ FAIL 2 | WARN 10697 | SKIP 11 | PASS 650 ]
       
       ══ Skipped tests (11) ══════════════════════════════════════════════════════════
       • On CRAN (11): 'test-extract-motif.R:177:1', 'test-extract-motif.R:336:1',
         'test-get-motif.R:1:1', 'test-have-motif.R:185:1', 'test-have-motif.R:211:1',
         'test-have-motif.R:849:1', 'test-have-motif.R:870:1',
         'test-have-motif.R:1422:1', 'test-have-motif.R:1432:1',
         'test-structure-matcher.R:58:1', 'test-view-motifs.R:35:1'
       
       ══ Failed tests ════════════════════════════════════════════════════════════════
       ── Failure ('test-igraph-utils.R:89:3'): repeated matching does not retain graph weak references ──
       Expected `unname(retained[["Ncells"]])` < 1000.
       Actual comparison: 856910.0 >= 1000.0
       Difference: 855910.0 >= 0
       ── Failure ('test-igraph-utils.R:90:3'): repeated matching does not retain graph weak references ──
       Expected `unname(retained[["Vcells"]])` < 4000.
       Actual comparison: 925519.0 >= 4000.0
       Difference: 921519.0 >= 0
       
       [ FAIL 2 | WARN 10697 | SKIP 11 | PASS 650 ]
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

