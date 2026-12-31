# martini (1.32.0)

* GitHub: <https://github.com/hclimente/martini>
* Email: <mailto:hector.climente@a.riken.jp>
* GitHub mirror: <https://github.com/cran/martini>

Run `revdepcheck::revdep_details(, "martini")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     Running examples in ‘martini-Ex.R’ failed
     The error most likely occurred in:
     
     > base::assign(".ptime", proc.time(), pos = "CheckExEnv")
     > ### Name: get_GI_network
     > ### Title: Get gene-interaction network.
     > ### Aliases: get_GI_network
     > 
     > ### ** Examples
     > 
     > get_GI_network(minigwas, snpMapping = minisnpMapping, ppi = minippi)
     Error in `set_vertex_attr()`:
     ! Argument `vertices` of `set_vertex_attr()` was supplied more than
       once.
     ℹ It was also supplied via its legacy name `index`.
     Backtrace:
         ▆
      1. └─martini::get_GI_network(...)
      2.   └─martini::get_GM_network(gwas, snpMapping = snpMapping)
      3.     └─martini::get_GS_network(gwas)
      4.       └─igraph::set_vertex_attr(gs, "chr", index = match(map[, "snp"], V(gs)$name), map[, "chr"])
      5.         └─cli::cli_abort(...)
      6.           └─rlang::abort(...)
     Execution halted
     ```

*   checking re-building of vignette outputs ... ERROR
     ```
     ...
     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     <error/rlang_error>
     Error in `set_vertex_attr()`:
     ! Argument `vertices` of `set_vertex_attr()` was supplied more than
       once.
     ℹ It was also supplied via its legacy name `index`.
     ---
     Backtrace:
         ▆
      1. └─martini::get_GI_network(...)
      2.   └─martini::get_GM_network(gwas, snpMapping = snpMapping)
      3.     └─martini::get_GS_network(gwas)
      4.       └─igraph::set_vertex_attr(gs, "chr", index = match(map[, "snp"], V(gs)$name), map[, "chr"])
     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     
     Error: processing vignette 'simulate_phenotype.Rmd' failed with diagnostics:
     Argument `vertices` of `set_vertex_attr()` was supplied more than once.
     ℹ It was also supplied via its legacy name `index`.
     --- failed re-building ‘simulate_phenotype.Rmd’
     
     SUMMARY: processing the following files failed:
       ‘scones_usage.Rmd’ ‘simulate_phenotype.Rmd’
     
     Error: Vignette re-building failed.
     Execution halted
     ```

## In both

*   checking tests ... ERROR
     ```
     ...
       ! Failed to evaluate './helper_minimum_data.R'.
       Caused by error in `set_vertex_attr()`:
       ! Argument `vertices` of `set_vertex_attr()` was supplied more than
         once.
       ℹ It was also supplied via its legacy name `index`.
       Backtrace:
            ▆
         1. └─testthat::test_check("martini")
         2.   └─testthat::test_dir(...)
         3.     └─testthat:::test_files(...)
         4.       └─testthat:::test_files_serial(...)
         5.         └─testthat:::test_files_setup_state(...)
         6.           └─testthat::source_test_helpers(".", env)
         7.             └─testthat::source_dir(path, "^helper.*\\.[rR]$", env = env, wrap = FALSE)
         8.               └─base::lapply(...)
         9.                 └─testthat (local) FUN(X[[i]], ...)
        10.                   └─testthat::source_file(...)
        11.                     ├─base::withCallingHandlers(...)
        12.                     └─base::eval(exprs, env)
        13.                       └─base::eval(exprs, env)
        14.                         └─martini::get_GS_network(minimum_gwas) at ./helper_minimum_data.R:36:1
        15.                           └─igraph::set_vertex_attr(gs, "chr", index = match(map[, "snp"], V(gs)$name), map[, "chr"])
        16.                             └─cli::cli_abort(...)
        17.                               └─rlang::abort(...)
       Execution halted
     ```

*   checking top-level files ... NOTE
     ```
     Non-standard file/directory found at top level:
       ‘codecov.yml’
     ```

*   checking R code for possible problems ... NOTE
     ```
     get_GI_network: no visible binding for global variable ‘gene1’
     get_GI_network: no visible binding for global variable ‘gene2’
     get_GM_network: no visible binding for global variable ‘gene’
     group_snps: no visible binding for global variable ‘.’
     Undefined global functions or variables:
       . gene gene1 gene2
     ```

*   checking Rd \usage sections ... NOTE
     ```
     Documented arguments not in \usage in Rd file 'organism_id2name.Rd':
       ‘organism’
     
     Functions with \usage entries need to have the appropriate \alias
     entries, and all their arguments documented.
     The \usage entries must correspond to syntactically valid R code.
     See chapter ‘Writing R documentation files’ in the ‘Writing R
     Extensions’ manual.
     ```

*   checking compilation flags used ... NOTE
     ```
     Compilation used the following non-portable flag(s):
       ‘-Wdate-time’ ‘-Werror=format-security’ ‘-Wformat’
     ```

