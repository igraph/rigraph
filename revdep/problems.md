# autograph (1.3.1)

* GitHub: <https://github.com/stocnet/autograph>
* Email: <mailto:james.hollway@graduateinstitute.ch>
* GitHub mirror: <https://github.com/cran/autograph>

Run `revdepcheck::revdep_details(, "autograph")` for more info

## Newly broken

*   checking tests ... ERROR
     ```
     ...
         'test-layout_scaling.R:26:3', 'test-layout_scaling.R:40:3',
         'test-layout_scaling.R:53:3', 'test-layout_scaling.R:62:3',
         'test-layout_scaling.R:73:3', 'test-layout_scaling.R:83:3',
         'test-plot_gof.R:27:3', 'test-plot_gof.R:37:3', 'test-plot_gof.R:48:3',
         'test-plot_gof.R:64:3', 'test-plot_summaries.R:14:3',
         'test-plot_summaries.R:28:3', 'test-plot_summaries.R:45:3',
         'test-plot_summaries.R:62:3', 'test-plot_summaries.R:82:3',
         'test-plot_summaries.R:96:3', 'test-plot_summaries.R:126:3',
         'test-plot_summaries.R:208:3', 'test-plot_summaries.R:234:3',
         'test-plot_summaries.R:258:3', 'test-plot_summaries.R:278:3',
         'test-plot_summaries.R:298:3', 'test-plot_summaries.R:323:3'
       • {goldfish} is not installed (6): 'test-plot_goldfish.R:258:3',
         'test-plot_goldfish.R:267:3', 'test-plot_goldfish.R:275:3',
         'test-plot_goldfish.R:287:3', 'test-plot_goldfish.R:299:3',
         'test-plot_goldfish.R:312:3'
       
       ══ Failed tests ════════════════════════════════════════════════════════════════
       ── Failure ('test-graph_completion.R:193:3'): only a symbol is looked up, and never a call ──
       Expected `autograph:::.completion_object("net", environment())` to be an S3 object.
       Actual OO type: none.
       
       [ FAIL 1 | WARN 4 | SKIP 208 | PASS 1573 ]
       Error:
       ! Test failures.
       Execution halted
     ```

# BDgraph (2.76)

* Email: <mailto:a.mohammadi@uva.nl>
* GitHub mirror: <https://github.com/cran/BDgraph>

Run `revdepcheck::revdep_details(, "BDgraph")` for more info

## Newly broken

*   checking tests ... ERROR
     ```
     ...
       +     stopifnot(!igraph::is_directed(plotted), igraph::ecount(plotted) == 1L,
       +               setequal(igraph::as_edgelist(plotted), nodes[2:3]))
       + 
       +     plotted <- capture_graph(fit, mode = "directed")
       +     stopifnot(igraph::is_directed(plotted),
       +               identical(igraph::as_edgelist(plotted), matrix(nodes[2:3], nrow = 1L)))
       + }
       > 
       > check_plot_graph()
       Error:
       ! The `diag` argument of `graph_from_adjacency_matrix()` is deprecated
         as of igraph 3.0.0.
       ℹ Please use the `loops` argument instead.
       Backtrace:
           ▆
        1. └─global check_plot_graph()
        2.   └─capture_graph(graph.sim(graph = adjacency), plotter = plot)
        3.     ├─base (local) plotter(x, layout = layout, ...)
        4.     └─BDgraph::plot.graph(x, layout = layout, ...)
        5.       └─BDgraph:::igraph_for_plot(x, cut = cut, mode = mode, diag = diag)
        6.         └─igraph::graph_from_adjacency_matrix(graph, mode = mode, diag = diag)
        7.           └─lifecycle::deprecate_soft(...)
        8.             └─lifecycle:::deprecate_stop0(msg)
        9.               └─rlang::cnd_signal(...)
       Execution halted
     ```

## In both

*   checking compilation flags used ... NOTE
     ```
     Compilation used the following non-portable flag(s):
       ‘-Wdate-time’ ‘-Werror=format-security’ ‘-Wformat’
     ```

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

# Boptbd (1.0.7)

* Email: <mailto:diboobayu@gmail.com>
* GitHub mirror: <https://github.com/cran/Boptbd>

Run `revdepcheck::revdep_details(, "Boptbd")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     > ### Title: Creates the graphical layout of resultant optimal design
     > ### Aliases: graphoptBbd
     > ### Keywords: Graphical layout
     > 
     > ### ** Examples
     > 
     >     ##To create the graphical layout of the D-optimal block design
     >     ##obtained using the treatment exchange algorithm for 
     >     trt.N <- 10  #Number of treatments
     >     blk.N <- 10  #Number of blocks
     >     alpha <- 0.1 #alpha value 
     >     beta  <- 0.1 #beta value 
     >     OptdesF <- rbind(1:10, c(2:10,1)) #Bayesian A-optimal block design (loop design)
     > 
     >     graphoptBbd(trt.N = 10, blk.N = 10, alpha = 0.1, beta = 0.1, OptdesF, Optcrit = "A")
     Error:
     ! `tkplot()` was deprecated in igraph 3.0.0 and is now defunct.
     Backtrace:
         ▆
      1. └─Boptbd::graphoptBbd(...)
      2.   └─igraph::tkplot(...)
      3.     └─lifecycle::deprecate_stop("3.0.0", "tkplot()")
      4.       └─lifecycle:::deprecate_stop0(msg)
      5.         └─rlang::cnd_signal(...)
     Execution halted
     ```

# c3net (1.1.1.1)

* Email: <mailto:altayscience@gmail.com>
* GitHub mirror: <https://github.com/cran/c3net>

Run `revdepcheck::revdep_details(, "c3net")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     > 
     > net <- c3net(expdata, network=TRUE)
     Warning: `graph.adjacency()` was deprecated in igraph 2.0.0.
     ℹ Please use `graph_from_adjacency_matrix()` instead.
     ℹ The deprecated feature was likely used in the c3net package.
       Please report the issue to the authors.
     Warning: `get.edgelist()` was deprecated in igraph 2.0.0.
     ℹ Please use `as_edgelist()` instead.
     ℹ The deprecated feature was likely used in the c3net package.
       Please report the issue to the authors.
     Warning: `graph.edgelist()` was deprecated in igraph 2.0.0.
     ℹ Please use `graph_from_edgelist()` instead.
     ℹ The deprecated feature was likely used in the c3net package.
       Please report the issue to the authors.
     Error:
     ! `tkplot()` was deprecated in igraph 3.0.0 and is now defunct.
     Backtrace:
         ▆
      1. └─c3net::c3net(expdata, network = TRUE)
      2.   └─c3net::netplot(net)
      3.     └─igraph::tkplot(z)
      4.       └─lifecycle::deprecate_stop("3.0.0", "tkplot()")
      5.         └─lifecycle:::deprecate_stop0(msg)
      6.           └─rlang::cnd_signal(...)
     Execution halted
     ```

# CBNplot (1.12.0)

* GitHub: <https://github.com/noriakis/CBNplot>
* Email: <mailto:nori@hgc.jp>
* GitHub mirror: <https://github.com/cran/CBNplot>

Run `revdepcheck::revdep_details(, "CBNplot")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     > ### Title: bngeneplot
     > ### Aliases: bngeneplot
     > 
     > ### ** Examples
     > 
     > data("exampleEaRes");data("exampleGeneExp")
     > res <- bngeneplot(results = exampleEaRes, exp = exampleGeneExp, pathNum = 1,
     +                   R = 10, convertSymbol = TRUE, expRow = "ENSEMBL")
     'select()' returned 1:1 mapping between keys and columns
     'select()' returned 1:1 mapping between keys and columns
     Warning: `set.edge.attribute()` was deprecated in igraph 2.0.0.
     ℹ Please use `set_edge_attr()` instead.
     ℹ The deprecated feature was likely used in the CBNplot package.
       Please report the issue at <https://github.com/noriakis/CBNplot/issues>.
     Error:
     ! `hub.score()` was deprecated in igraph 2.0.0 and is now defunct.
     ℹ Please use `hits_scores()` instead.
     Backtrace:
         ▆
      1. └─CBNplot::bngeneplot(...)
      2.   └─igraph::hub.score(g, scale = TRUE, weights = E(g)$color)
      3.     └─lifecycle::deprecate_stop("2.0.0", "hub.score()", "hits_scores()")
      4.       └─lifecycle:::deprecate_stop0(msg)
      5.         └─rlang::cnd_signal(...)
     Execution halted
     ```

*   checking tests ... ERROR
     ```
     ...
         3. │   └─testthat:::quasi_capture(...)
         4. │     ├─testthat (local) .capture(...)
         5. │     │ └─base::withCallingHandlers(...)
         6. │     └─rlang::eval_bare(quo_get_expr(.quo), quo_get_env(.quo))
         7. └─CBNplot::bnpathplotCustom(...)
         8.   └─igraph::hub.score(g, scale = TRUE, weights = E(g)$color)
         9.     └─lifecycle::deprecate_stop("2.0.0", "hub.score()", "hits_scores()")
        10.       └─lifecycle:::deprecate_stop0(msg)
        11.         └─rlang::cnd_signal(...)
       ── Error ('test-utils.R:6:5'): utilities: not produce errors in variou parameters ──
       <lifecycle_error_deprecated/defunctError/rlang_error/error/condition>
       Error: `hub.score()` was deprecated in igraph 2.0.0 and is now defunct.
       i Please use `hits_scores()` instead.
       Backtrace:
           ▆
        1. └─CBNplot::bngeneplot(...) at test-utils.R:6:5
        2.   └─igraph::hub.score(g, scale = TRUE, weights = E(g)$color)
        3.     └─lifecycle::deprecate_stop("2.0.0", "hub.score()", "hits_scores()")
        4.       └─lifecycle:::deprecate_stop0(msg)
        5.         └─rlang::cnd_signal(...)
       
       [ FAIL 18 | WARN 152 | SKIP 0 | PASS 1 ]
       Error:
       ! Test failures.
       Execution halted
     ```

*   checking re-building of vignette outputs ... ERROR
     ```
     ...
     Quitting from CBNplot_basic_usage.Rmd:58-60 [usecase]
     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     <error/lifecycle_error_deprecated>
     Error:
     ! `hub.score()` was deprecated in igraph 2.0.0 and is now defunct.
     ℹ Please use `hits_scores()` instead.
     ---
     Backtrace:
         ▆
      1. └─CBNplot::bngeneplot(...)
      2.   └─igraph::hub.score(g, scale = TRUE, weights = E(g)$color)
      3.     └─lifecycle::deprecate_stop("2.0.0", "hub.score()", "hits_scores()")
      4.       └─lifecycle:::deprecate_stop0(msg)
     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     
     Error: processing vignette 'CBNplot_basic_usage.Rmd' failed with diagnostics:
     `hub.score()` was deprecated in igraph 2.0.0 and is now defunct.
     ℹ Please use `hits_scores()` instead.
     --- failed re-building ‘CBNplot_basic_usage.Rmd’
     
     SUMMARY: processing the following file failed:
       ‘CBNplot_basic_usage.Rmd’
     
     Error: Vignette re-building failed.
     Execution halted
     ```

# cfid (0.2.0)

* GitHub: <https://github.com/santikka/cfid>
* Email: <mailto:santtuth@gmail.com>
* GitHub mirror: <https://github.com/cran/cfid>

Run `revdepcheck::revdep_details(, "cfid")` for more info

## Newly broken

*   checking tests ... ERROR
     ```
     ...
       Expected `import_graph(ig)` to be identical to `dag("X -> Z -> Y X <-> Y")`.
       Differences:
         `dim(actual)`: 5 5
       `dim(expected)`: 4 4
       
       `attr(actual, 'labels')[2:5]`:   "Z" "Y" "U[X,Y]" "U[Z,Y]"
       `attr(expected, 'labels')[2:4]`: "Z" "Y" "U[X,Y]"         
       
       `attr(actual, 'latent')[2:5]`:   FALSE FALSE TRUE TRUE
       `attr(expected, 'latent')[2:4]`: FALSE FALSE TRUE     
       
         `attr(actual, 'order')`: 4 5 3 1 2
       `attr(expected, 'order')`: 4 1 2 3  
       
       `attr(actual, 'text')`:   "X; Z; Y; X -> Z; Y -> X; X <-> Y; Z <-> Y"
       `attr(expected, 'text')`: "X; Z; Y; X -> Z; Z -> Y; X <-> Y"         
       
               `actual`: 0 0 1 1 0 1 0 0 0 1 and 15 more...
       `expected[2:16]`: 0 0 1 1 0 0 0 0 1 0            ...
       
       
       [ FAIL 1 | WARN 3 | SKIP 0 | PASS 221 ]
       Error:
       ! Test failures.
       Execution halted
     ```

# comato (1.1)

* Email: <mailto:andreas.muehling@tum.de>
* GitHub mirror: <https://github.com/cran/comato>

Run `revdepcheck::revdep_details(, "comato")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     > g2 = set.vertex.attribute(erdos.renyi.game(5, 0.7, type="gnp"), "name", value=1:5)
     > g3 = set.vertex.attribute(erdos.renyi.game(5, 0.7, type="gnp"), "name", value=1:5)
     > E(g1)$name <- rep("", length(E(g1)))
     > E(g2)$name <- rep("", length(E(g2)))
     > E(g3)$name <- rep("", length(E(g3)))
     > #Create conceptmaps object from three conceptmap objects
     > simple_cms = conceptmaps(list(conceptmap(g1), conceptmap(g2), conceptmap(g3)))
     > 
     > plot(simple_cms, layout="spring")
     Warning: `graph.union()` was deprecated in igraph 2.0.0.
     ℹ Please use `union.igraph()` instead.
     ℹ The deprecated feature was likely used in the comato package.
       Please report the issue to the authors.
     Error:
     ! `layout.spring()` was deprecated in igraph 2.1.0 and is now defunct.
     ℹ Please use `layout_with_fr()` instead.
     Backtrace:
         ▆
      1. ├─base::plot(simple_cms, layout = "spring")
      2. └─comato:::plot.conceptmaps(simple_cms, layout = "spring")
      3.   └─igraph::layout.spring(union)
      4.     └─lifecycle::deprecate_stop("2.1.0", "layout.spring()", "layout_with_fr()")
      5.       └─lifecycle:::deprecate_stop0(msg)
      6.         └─rlang::cnd_signal(...)
     Execution halted
     ```

## In both

*   checking S3 generic/method consistency ... NOTE
     ```
     Mismatches for apparent methods not registered:
     min:
       function(..., na.rm)
     min.distance:
       function(centers, com, layouts)
     See section ‘Registering S3 methods’ in the ‘Writing R Extensions’
     manual.
     ```

*   checking R code for possible problems ... NOTE
     ```
     Found if() conditions comparing class() to string:
     File ‘comato/R/concept_maps.r’: if (class(m) != "conceptmap") ...
     Use inherits() (or maybe is()) instead.
     ```

# condiments (1.20.0)

* GitHub: <https://github.com/HectorRDB/condiments>
* Email: <mailto:hector.rouxdebezieux@berkeley.edu>
* GitHub mirror: <https://github.com/cran/condiments>

Run `revdepcheck::revdep_details(, "condiments")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     > rd <- slingshotExample$rd
     > cl <- slingshotExample$cl
     > condition <- factor(rep(c('A','B'), length.out = nrow(rd)))
     > condition[110:139] <- 'A'
     > sds <- slingshot::slingshot(rd, cl)
     Warning: `graph.adjacency()` was deprecated in igraph 2.0.0.
     ℹ Please use `graph_from_adjacency_matrix()` instead.
     ℹ The deprecated feature was likely used in the TrajectoryUtils package.
       Please report the issue at <https://github.com/LTLA/TrajectoryUtils/issues>.
     Warning: `minimum.spanning.tree()` was deprecated in igraph 2.0.0.
     ℹ Please use `mst()` instead.
     ℹ The deprecated feature was likely used in the TrajectoryUtils package.
       Please report the issue at <https://github.com/LTLA/TrajectoryUtils/issues>.
     Warning: `get.edge.ids()` was deprecated in igraph 2.1.0.
     ℹ Please use `get_edge_ids()` instead.
     ℹ The deprecated feature was likely used in the TrajectoryUtils package.
       Please report the issue at <https://github.com/LTLA/TrajectoryUtils/issues>.
     Warning: `delete.edges()` was deprecated in igraph 2.0.0.
     ℹ Please use `delete_edges()` instead.
     ℹ The deprecated feature was likely used in the TrajectoryUtils package.
       Please report the issue at <https://github.com/LTLA/TrajectoryUtils/issues>.
     Error in vapply(forest, function(tree) { : values must be length 1,
      but FUN(X[[1]]) result is length 0
     Calls: <Anonymous> ... getLineages -> getLineages -> getLineages -> .local -> vapply
     Execution halted
     ```

*   checking tests ... ERROR
     ```
     ...
         8.         ├─slingshot::getLineages(...)
         9.         └─slingshot::getLineages(...)
        10.           └─slingshot (local) .local(data, clusterLabels, ...)
        11.             └─base::vapply(...)
       ── Error ('test_utils.R:12:1'): (code run outside of `test_that()`) ────────────
       Error in `vapply(forest, function(tree) {     if (length(igraph::V(tree)) == 1) {         return(names(igraph::V(tree)))     }     if (any(start.clus %in% names(igraph::V(tree)))) {         return(start.clus[start.clus %in% names(igraph::V(tree))][1])     }     adj <- igraph::as_adjacency_matrix(tree, sparse = FALSE)     leaves <- rownames(adj)[rowSums(adj) == 1]     avg.lineage.length <- vapply(leaves, function(l) {         ends <- leaves[leaves != l]         paths <- igraph::shortest_paths(tree, from = l, to = ends, mode = "out", output = "vpath")$vpath         mean(vapply(paths, length, 0))     }, 0)     return(names(avg.lineage.length)[which.max(avg.lineage.length)]) }, FUN.VALUE = "")`: values must be length 1,
        but FUN(X[[1]]) result is length 0
       Backtrace:
            ▆
         1. ├─slingshot::slingshot(rd, cl) at test_utils.R:12:1
         2. └─slingshot::slingshot(rd, cl)
         3.   ├─slingshot::slingshot(...)
         4.   └─slingshot::slingshot(...)
         5.     └─slingshot (local) .local(data, clusterLabels, ...)
         6.       ├─slingshot::getLineages(...)
         7.       └─slingshot::getLineages(...)
         8.         ├─slingshot::getLineages(...)
         9.         └─slingshot::getLineages(...)
        10.           └─slingshot (local) .local(data, clusterLabels, ...)
        11.             └─base::vapply(...)
       
       [ FAIL 9 | WARN 4 | SKIP 1 | PASS 0 ]
       Error:
       ! Test failures.
       Execution halted
     ```

*   checking re-building of vignette outputs ... ERROR
     ```
     ...
         ▆
      1. ├─slingshot::slingshot(rd, df$cl)
      2. └─slingshot::slingshot(rd, df$cl)
      3.   └─slingshot (local) .local(data, clusterLabels, ...)
      4.     ├─slingshot::getLineages(...)
      5.     └─slingshot::getLineages(...)
      6.       ├─slingshot::getLineages(...)
      7.       └─slingshot::getLineages(...)
      8.         └─slingshot (local) .local(data, clusterLabels, ...)
      9.           └─base::vapply(...)
     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     
     Error: processing vignette 'controls.Rmd' failed with diagnostics:
     values must be length 1,
      but FUN(X[[1]]) result is length 0
     --- failed re-building ‘controls.Rmd’
     
     --- re-building ‘examples.Rmd’ using rmarkdown
     --- finished re-building ‘examples.Rmd’
     
     SUMMARY: processing the following files failed:
       ‘condiments.Rmd’ ‘controls.Rmd’
     
     Error: Vignette re-building failed.
     Execution halted
     ```

## In both

*   checking R code for possible problems ... NOTE
     ```
     .condition_sling: no visible binding for global variable ‘.’
     .condition_sling : <anonymous>: no visible binding for global variable
       ‘.’
     .distinct_inputs: no visible binding for global variable ‘Samples’
     .distinct_inputs: no visible binding for global variable ‘.’
     .fateSelectionTest: no visible binding for global variable ‘pair’
     .fateSelectionTest: no visible binding for global variable ‘statistic’
     .fateSelectionTest: no visible binding for global variable ‘p.value’
     .multiple_samples: no visible binding for global variable ‘p.value’
     .progressionTest: no visible binding for global variable ‘lineage’
     .progressionTest: no visible binding for global variable ‘statistic’
     .progressionTest: no visible binding for global variable ‘p.value’
     .topologyTest_multipleSamples: no visible binding for global variable
       ‘p.value’
     fateSelectionTest_multipleSamples,SlingshotDataSet: no visible binding
       for global variable ‘condition’
     progressionTest_multipleSamples,SlingshotDataSet: no visible binding
       for global variable ‘condition’
     Undefined global functions or variables:
       . Samples condition lineage p.value pair statistic
     ```

*   checking Rd cross-references ... NOTE
     ```
     Found the following Rd file(s) with Rd \link{} targets missing package
     anchors:
       fateSelectionTest.Rd: SlingshotDataSet, SingleCellExperiment,
         classifier_test, mmd_test, wasserstein_permut
       fateSelectionTest_multipleSamples.Rd: SlingshotDataSet,
         SingleCellExperiment
       imbalance_score.Rd: SingleCellExperiment, colData
       progressionTest.Rd: SlingshotDataSet, SingleCellExperiment, mmd_test,
         classifier_test, wasserstein_permut, ks_test
       progressionTest_multipleSamples.Rd: SlingshotDataSet,
         SingleCellExperiment
       slingshot_conditions.Rd: SlingshotDataSet, SingleCellExperiment
       topologyTest.Rd: SlingshotDataSet, SingleCellExperiment, ks_test,
         classifier_test, mmd_test, wasserstein_permut, distinct_test
       topologyTest_multipleSamples.Rd: SlingshotDataSet,
         SingleCellExperiment
     Please provide package anchors for all Rd \link{} targets not in the
     package itself and the base packages.
     ```

# cranly (0.6.0)

* GitHub: <https://github.com/ikosmidis/cranly>
* Email: <mailto:ioannis.kosmidis@warwick.ac.uk>
* GitHub mirror: <https://github.com/cran/cranly>

Run `revdepcheck::revdep_details(, "cranly")` for more info

## Newly broken

*   checking re-building of vignette outputs ... ERROR
     ```
     ...
         ▆
      1. ├─base::summary(package_network)
      2. └─cranly:::summary.cranly_network(package_network)
      3.   └─igraph::eigen_centrality(cranly_graph, scale = FALSE)
      4.     └─lifecycle::deprecate_stop(...)
      5.       └─lifecycle:::deprecate_stop0(msg)
     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     
     Error: processing vignette 'cranly.Rmd' failed with diagnostics:
     The `scale` argument of `eigen_centrality()` always as if TRUE as of
     igraph 2.1.1.
     ℹ Normalization is always performed
     --- failed re-building ‘cranly.Rmd’
     
     --- re-building ‘dependence_trees.Rmd’ using rmarkdown
     --- finished re-building ‘dependence_trees.Rmd’
     
     --- re-building ‘extractors.Rmd’ using rmarkdown
     --- finished re-building ‘extractors.Rmd’
     
     SUMMARY: processing the following file failed:
       ‘cranly.Rmd’
     
     Error: Vignette re-building failed.
     Execution halted
     ```

# dci (1.0.3)

* GitHub: <https://github.com/aarkilanian/dci>
* Email: <mailto:a.arkilanian@gmail.com>
* GitHub mirror: <https://github.com/cran/dci>

Run `revdepcheck::revdep_details(, "dci")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
          ▆
       1. ├─dci::river_net(...)
       2. │ └─dci:::node_labeling(net)
       3. │   └─activate(net, nodes) %>% ...
       4. ├─dplyr::mutate(...)
       5. ├─tidygraph:::mutate.tbl_graph(...)
       6. │ └─tidygraph::mutate_as_tbl(.data, !!!dot)
       7. │   ├─dplyr::mutate(d_tmp, ...)
       8. │   ├─sf:::mutate.sf(d_tmp, ...)
       9. │   │ └─sf:::.re_sf(NextMethod(), sf_column_name = sf_column_name, agr)
      10. │   │   └─base::stopifnot(...)
      11. │   ├─base::NextMethod()
      12. │   └─dplyr:::mutate.data.frame(d_tmp, ...)
      13. │     └─dplyr:::mutate_cols(.data, dplyr_quosures(...), by)
      14. │       ├─base::withCallingHandlers(...)
      15. │       └─dplyr:::mutate_col(dots[[i]], data, mask, new_columns)
      16. │         └─mask$eval_all_mutate(quo)
      17. │           └─dplyr (local) eval()
      18. └─tidygraph::map_bfs(...)
      19.   └─tidygraph:::bfs_df(graph, root, mode, unreachable)
      20.     └─igraph::bfs(...)
      21.       └─lifecycle::deprecate_stop("2.2.0", "bfs(father = )", "bfs(parent = )")
      22.         └─lifecycle:::deprecate_stop0(msg)
      23.           └─rlang::cnd_signal(...)
     Execution halted
     ```

*   checking tests ... ERROR
     ```
     ...
       
       ══ Failed tests ════════════════════════════════════════════════════════════════
       ── Error ('test-label.R:6:3'): Correct node labels created ─────────────────────
       <dplyr:::mutate_error/rlang_error/error/condition>
       Error in `stopifnot(!inherits(x, "sf"), !missing(sf_column_name), !missing(agr))`: i In argument: `node_label = tidygraph::map_bfs(...)`.
       Caused by error:
       ! The `father` argument of `bfs()` was deprecated in igraph 2.2.0 and is now defunct.
       i Please use the `parent` argument instead.
       ── Error ('test-label.R:18:3'): Correct member labels created ──────────────────
       <dplyr:::mutate_error/rlang_error/error/condition>
       Error in `stopifnot(!inherits(x, "sf"), !missing(sf_column_name), !missing(agr))`: i In argument: `member_label = tidygraph::map_dfs_int(...)`.
       Caused by error:
       ! The `father` argument of `dfs()` was deprecated in igraph 2.2.0 and is now defunct.
       i Please use the `parent` argument instead.
       ── Error ('test-river_net.R:18:3'): Simple river network is created ────────────
       <dplyr:::mutate_error/rlang_error/error/condition>
       Error in `stopifnot(!inherits(x, "sf"), !missing(sf_column_name), !missing(agr))`: i In argument: `node_label = tidygraph::map_bfs(...)`.
       Caused by error:
       ! The `father` argument of `bfs()` was deprecated in igraph 2.2.0 and is now defunct.
       i Please use the `parent` argument instead.
       
       [ FAIL 3 | WARN 10 | SKIP 1 | PASS 46 ]
       Error:
       ! Test failures.
       Execution halted
     ```

*   checking re-building of vignette outputs ... ERROR
     ```
     ...
      15. │     └─dplyr:::mutate_cols(.data, dplyr_quosures(...), by)
      16. │       ├─base::withCallingHandlers(...)
      17. │       └─dplyr:::mutate_col(dots[[i]], data, mask, new_columns)
      18. │         └─mask$eval_all_mutate(quo)
      19. │           └─dplyr (local) eval()
      20. └─tidygraph::map_bfs(...)
      21.   └─tidygraph:::bfs_df(graph, root, mode, unreachable)
      22.     └─igraph::bfs(...)
      23.       └─lifecycle::deprecate_stop("2.2.0", "bfs(father = )", "bfs(parent = )")
      24.         └─lifecycle:::deprecate_stop0(msg)
     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     
     Error: processing vignette 'user_guide.Rmd' failed with diagnostics:
     ℹ In argument: `node_label = tidygraph::map_bfs(...)`.
     Caused by error:
     ! The `father` argument of `bfs()` was deprecated in igraph 2.2.0 and is
       now defunct.
     ℹ Please use the `parent` argument instead.
     --- failed re-building ‘user_guide.Rmd’
     
     SUMMARY: processing the following file failed:
       ‘user_guide.Rmd’
     
     Error: Vignette re-building failed.
     Execution halted
     ```

# degreenet (1.3-7)

* Email: <mailto:handcock@stat.ucla.edu>
* GitHub mirror: <https://github.com/cran/degreenet>

Run `revdepcheck::revdep_details(, "degreenet")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     Running examples in ‘degreenet-Ex.R’ failed
     The error most likely occurred in:
     
     > base::assign(".ptime", proc.time(), pos = "CheckExEnv")
     > ### Name: reedmolloy
     > ### Title: Generate a undirected network with a given sequence of degrees
     > ### Aliases: reedmolloy
     > ### Keywords: models
     > 
     > ### ** Examples
     > 
     > # Now, simulate a Poisson Lognormal distribution over 100
     > # observations with mean = -1 and s.d. = 1.
     > 
     > set.seed(2)
     > s4 <- simpln(n=100, v=c(-1,1))
     > table(s4)
     s4
      1  2  3  4  5  6 
     65 18  7  4  4  2 
     > #
     > simr <- reedmolloy(s4)
     Error in reedmolloy(s4) : 
       The reedmolloy function failed to form a valid network from the passed degree sequence.
     Execution halted
     ```

## In both

*   checking compilation flags used ... NOTE
     ```
     Compilation used the following non-portable flag(s):
       ‘-Wdate-time’ ‘-Werror=format-security’ ‘-Wformat’
     ```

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

# ECoL (0.4.4)

* GitHub: <https://github.com/lpfgarcia/ECoL>
* Email: <mailto:luis.garcia@unb.br>
* GitHub mirror: <https://github.com/cran/ECoL>

Run `revdepcheck::revdep_details(, "ECoL")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     ! `hub.score()` was deprecated in igraph 2.0.0 and is now defunct.
     ℹ Please use `hits_scores()` instead.
     Backtrace:
          ▆
       1. ├─ECoL::complexity(Species ~ ., iris)
       2. └─ECoL:::complexity.formula(Species ~ ., iris)
       3.   └─ECoL:::complexity.default(...)
       4.     ├─base::unlist(...)
       5.     └─base::sapply(...)
       6.       └─base::lapply(X = X, FUN = FUN, ...)
       7.         └─ECoL (local) FUN(X[[i]], ...)
       8.           ├─base::do.call(group, list(x = x, y = y, summary = summary, ...))
       9.           ├─ECoL::network(x = `<data.frame>`, y = `<fct>`, summary = `<chr>`)
      10.           └─ECoL:::network.default(x = `<data.frame>`, y = `<fct>`, summary = `<chr>`)
      11.             └─base::sapply(...)
      12.               └─base::lapply(X = X, FUN = FUN, ...)
      13.                 └─ECoL (local) FUN(X[[i]], ...)
      14.                   ├─base::eval(call(paste("class", f, sep = "."), graph))
      15.                   │ └─base::eval(call(paste("class", f, sep = "."), graph))
      16.                   └─ECoL:::class.G3(`<S3: igraph>`)
      17.                     └─igraph::hub.score(graph)
      18.                       └─lifecycle::deprecate_stop("2.0.0", "hub.score()", "hits_scores()")
      19.                         └─lifecycle:::deprecate_stop0(msg)
      20.                           └─rlang::cnd_signal(...)
     Execution halted
     ```

*   checking tests ... ERROR
     ```
     ...
        20.                           └─rlang::cnd_signal(...)
       ── Error ('test_network.R:11:3'): multiclass.result ────────────────────────────
       <lifecycle_error_deprecated/defunctError/rlang_error/error/condition>
       Error: `hub.score()` was deprecated in igraph 2.0.0 and is now defunct.
       ℹ Please use `hits_scores()` instead.
       Backtrace:
            ▆
         1. ├─ECoL::network(Species ~ ., iris, measures = "G3", summary = "mean") at test_network.R:11:3
         2. └─ECoL:::network.formula(Species ~ ., iris, measures = "G3", summary = "mean")
         3.   └─ECoL:::network.default(...)
         4.     └─base::sapply(...)
         5.       └─base::lapply(X = X, FUN = FUN, ...)
         6.         └─ECoL (local) FUN(X[[i]], ...)
         7.           ├─base::eval(call(paste("class", f, sep = "."), graph))
         8.           │ └─base::eval(call(paste("class", f, sep = "."), graph))
         9.           └─ECoL:::class.G3(`<S3: igraph>`)
        10.             └─igraph::hub.score(graph)
        11.               └─lifecycle::deprecate_stop("2.0.0", "hub.score()", "hits_scores()")
        12.                 └─lifecycle:::deprecate_stop0(msg)
        13.                   └─rlang::cnd_signal(...)
       
       [ FAIL 3 | WARN 4 | SKIP 0 | PASS 96 ]
       Error:
       ! Test failures.
       Execution halted
     ```

# epiNEM (1.36.0)

* GitHub: <https://github.com/cbg-ethz/epiNEM>
* Email: <mailto:martinpirkl@yahoo.de>
* GitHub mirror: <https://github.com/cran/epiNEM>

Run `revdepcheck::revdep_details(, "epiNEM")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     > rownames(data) <- paste("E", 1:100, sep = "_")
     > res <- epiNEM(data, method = "exhaustive")
     > plot(res)
     Warning: `graph.adjacency()` was deprecated in igraph 2.0.0.
     ℹ Please use `graph_from_adjacency_matrix()` instead.
     ℹ The deprecated feature was likely used in the epiNEM package.
       Please report the issue at <https://github.com/cbg-ethz/epiNEM/issues>.
     Warning: `layout.fruchterman.reingold()` was deprecated in igraph 2.1.0.
     ℹ Please use `layout_with_fr()` instead.
     ℹ The deprecated feature was likely used in the igraph package.
       Please report the issue at <https://github.com/igraph/rigraph/issues>.
     Error in `plot.igraph()`:
     ! Invalid length for edge aesthetic arrow.size.
     ✖ It has length 8, but must be length 1 or 5.
     ℹ The graph has 5 edges.
     Backtrace:
         ▆
      1. ├─base::plot(res)
      2. └─epiNEM:::plot.epiNEM(res)
      3.   └─igraph::plot.igraph(...)
      4.     └─igraph:::i.check_aes_lengths(...)
      5.       └─igraph (local) one_scope(edge, ec, "edge", "edges")
      6.         └─cli::cli_abort(...)
      7.           └─rlang::abort(...)
     Execution halted
     ```

*   checking re-building of vignette outputs ... ERROR
     ```
     ...
     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     <error/rlang_error>
     Error in `plot.igraph()`:
     ! Invalid length for edge aesthetic arrow.size.
     ✖ It has length 8, but must be length 1 or 5.
     ℹ The graph has 5 edges.
     ---
     Backtrace:
         ▆
      1. ├─base::plot(res)
      2. └─epiNEM:::plot.epiNEM(res)
      3.   └─igraph::plot.igraph(...)
     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     
     Error: processing vignette 'epiNEM.Rmd' failed with diagnostics:
     Invalid length for edge aesthetic arrow.size.
     ✖ It has length 8, but must be length 1 or 5.
     ℹ The graph has 5 edges.
     --- failed re-building ‘epiNEM.Rmd’
     
     SUMMARY: processing the following file failed:
       ‘epiNEM.Rmd’
     
     Error: Vignette re-building failed.
     Execution halted
     ```

## In both

*   checking foreign function calls ... NOTE
     ```
     Foreign function call to a different package:
       .Call("getTruthTable_R", ..., PACKAGE = "BoolNet")
     See chapter ‘System and foreign language interfaces’ in the ‘Writing R
     Extensions’ manual.
     ```

*   checking R code for possible problems ... NOTE
     ```
     SimEpiNEM: no visible global function definition for ‘epiNEM2Bg’
     SimEpiNEM: no visible global function definition for ‘dummyCNOlist’
     SimEpiNEM: no visible global function definition for ‘readSIF’
     SimEpiNEM: no visible global function definition for ‘preprocessing’
     SimEpiNEM: no visible global function definition for ‘absorption’
     SimEpiNEM: no visible global function definition for ‘bnem’
     SimEpiNEM: no visible binding for global variable ‘popSize’
     SimEpiNEM: no visible global function definition for ‘computeFc’
     SimEpiNEM: no visible global function definition for
       ‘simulateStatesRecursive’
     SimEpiNEM: no visible global function definition for ‘dnf2adj’
     epiNEM: no visible binding for global variable ‘inference’
     plot.epiSim: no visible binding for global variable ‘sim’
     plot.epiSim: no visible global function definition for ‘layout’
     plot.epiSim: no visible global function definition for ‘boxplot’
     plot.epiSim: no visible global function definition for ‘abline’
     plot.epiSim: no visible global function definition for ‘axis’
     Undefined global functions or variables:
       abline absorption axis bnem boxplot computeFc dnf2adj dummyCNOlist
       epiNEM2Bg inference layout popSize preprocessing readSIF sim
       simulateStatesRecursive
     Consider adding
       importFrom("graphics", "abline", "axis", "boxplot", "layout")
     to your NAMESPACE file.
     ```

# fastRG (0.4.0)

* GitHub: <https://github.com/RoheLab/fastRG>
* Email: <mailto:alexpghayes@gmail.com>
* GitHub mirror: <https://github.com/cran/fastRG>

Run `revdepcheck::revdep_details(, "fastRG")` for more info

## Newly broken

*   checking tests ... ERROR
     ```
     ...
       
           equals, is_less_than, not
       
       Saving _problems/test-poisson_edges-35.R
       Saving _problems/test-poisson_edges-40.R
       [ FAIL 2 | WARN 1 | SKIP 0 | PASS 111 ]
       
       ══ Failed tests ════════════════════════════════════════════════════════════════
       ── Failure ('test-poisson_edges.R:35:3'): undirected graphs poisson_edges = FALSE ──
       Expected `max(as_adjacency_matrix(igraph))` to equal 1.
       Differences:
         `actual`: 2.0
       `expected`: 1.0
       
       ── Failure ('test-poisson_edges.R:40:3'): undirected graphs poisson_edges = FALSE ──
       Expected `max(as_adjacency_matrix(tbl_graph))` to equal 1.
       Differences:
         `actual`: 2.0
       `expected`: 1.0
       
       
       [ FAIL 2 | WARN 1 | SKIP 0 | PASS 111 ]
       Error:
       ! Test failures.
       Execution halted
     ```

# FELLA (1.32.0)

* Email: <mailto:sergi.picart@upc.edu>
* GitHub mirror: <https://github.com/cran/FELLA>

Run `revdepcheck::revdep_details(, "FELLA")` for more info

## Newly broken

*   checking whether package ‘FELLA’ can be installed ... WARNING
     ```
     Found the following significant warnings:
       Warning: `graph.empty()` was deprecated in igraph 2.1.0.
     See ‘<lib>/FELLA.Rcheck/00install.out’ for details.
     ```

## In both

*   checking re-building of vignette outputs ... ERROR
     ```
     ...
       Please report the issue to the authors.
     Computing probabilities for random subgraphs... (this may take a while)
     Directory /tmp/RtmpXj3COt/working_dir/RtmpyJ0aZ4/my_database does not exist. Creating it...
     Done.
     Done.
     Computing diffusion.matrix... (this may take a while and use some memory)
     Warning: `as.undirected()` was deprecated in igraph 2.1.0.
     ℹ Please use `as_undirected()` instead.
     ℹ The deprecated feature was likely used in the FELLA package.
       Please report the issue to the authors.
     Warning: `graph.laplacian()` was deprecated in igraph 2.0.0.
     ℹ Please use `laplacian_matrix()` instead.
     ℹ The deprecated feature was likely used in the FELLA package.
       Please report the issue to the authors.
     Warning: The `normalized` argument of `laplacian_matrix()` is deprecated as of igraph
     2.0.3.
     ℹ Please use the `normalization` argument instead.
     ℹ The deprecated feature was likely used in the igraph package.
       Please report the issue at <https://github.com/igraph/rigraph/issues>.
     Killed
     SUMMARY: processing the following files failed:
       ‘musmusculus.Rmd’ ‘zebrafish.Rmd’ ‘FELLA.Rnw’
     
     Error: Vignette re-building failed.
     Execution halted
     ```

*   checking sizes of PDF files under ‘inst/doc’ ... WARNING
     ```
       ‘gs+qpdf’ made some significant size reductions:
          compacted ‘FELLA.pdf’ from 1130Kb to 624Kb
       consider running tools::compactPDF(gs_quality = "ebook") on these files,
       or build the source package with --compact-vignettes=both
     ```

*   checking R code for possible problems ... NOTE
     ```
     buildGraphFromKEGGREST: no visible global function definition for
       ‘capture.output’
     Undefined global functions or variables:
       capture.output
     Consider adding
       importFrom("utils", "capture.output")
     to your NAMESPACE file.
     ```

*   checking Rd \usage sections ... NOTE
     ```
     Documented arguments not in \usage in Rd file 'dot-params.Rd':
       ‘databaseDir’ ‘internalDir’ ‘object’ ‘data’ ‘type’ ‘level’ ‘method’
       ‘methods’ ‘approx’ ‘loadMatrix’ ‘threshold’
       ‘thresholdConnectedComponent’ ‘plimit’ ‘nlimit’ ‘niter’ ‘layout’
       ‘graph’ ‘GOterm’ ‘GONamesAsLabels’ ‘LabelLengthAtPlot’
       ‘godata.options’ ‘mart.options’ ‘p.adjust’ ‘dampingFactor’ ‘t.df’
       ‘compounds’ ‘compoundsBackground’ ‘NamesAsLabels’ ‘capPscores’
     
     Documented arguments not in \usage in Rd file 'infere.con2ec.Rd':
       ‘gene2enyzme’
     
     Functions with \usage entries need to have the appropriate \alias
     entries, and all their arguments documented.
     The \usage entries must correspond to syntactically valid R code.
     See chapter ‘Writing R documentation files’ in the ‘Writing R
     Extensions’ manual.
     ```

# ggm (2.5.4)

* Email: <mailto:giovanni.marchetti@unifi.it>
* GitHub mirror: <https://github.com/cran/ggm>

Run `revdepcheck::revdep_details(, "ggm")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     +              0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
     +              1,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,
     +              0,0,0,0,0,0,0,0,0,0,0,1,0,1,0,0),16,16,byrow=TRUE)
     > M <- c(3,5,6,15,16)
     > C <- c(4,7)
     > AG(ex, M, C, plot = TRUE)
     Warning: `graph()` was deprecated in igraph 2.1.0.
     ℹ Please use `make_graph()` instead.
     ℹ The deprecated feature was likely used in the ggm package.
       Please report the issue to the authors.
     Warning: `get.edgelist()` was deprecated in igraph 2.0.0.
     ℹ Please use `as_edgelist()` instead.
     ℹ The deprecated feature was likely used in the ggm package.
       Please report the issue to the authors.
     Error:
     ! `tkplot()` was deprecated in igraph 3.0.0 and is now defunct.
     Backtrace:
         ▆
      1. └─ggm::AG(ex, M, C, plot = TRUE)
      2.   └─ggm (local) plotfun(fr, ...)
      3.     └─igraph::tkplot(...)
      4.       └─lifecycle::deprecate_stop("3.0.0", "tkplot()")
      5.         └─lifecycle:::deprecate_stop0(msg)
      6.           └─rlang::cnd_signal(...)
     Execution halted
     ```

# ggraph (2.2.2)

* GitHub: <https://github.com/thomasp85/ggraph>
* Email: <mailto:thomasp85@gmail.com>
* GitHub mirror: <https://github.com/cran/ggraph>

Run `revdepcheck::revdep_details(, "ggraph")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     Caused by error:
     ! The `father` argument of `bfs()` was deprecated in igraph 2.2.0 and is
       now defunct.
     ℹ Please use the `parent` argument instead.
     Backtrace:
          ▆
       1. ├─tbl_graph(flare$vertices, flare$edges) %>% ...
       2. ├─dplyr::mutate(...)
       3. ├─tidygraph:::mutate.tbl_graph(...)
       4. │ └─tidygraph::mutate_as_tbl(.data, !!!dot)
       5. │   ├─dplyr::mutate(d_tmp, ...)
       6. │   └─dplyr:::mutate.data.frame(d_tmp, ...)
       7. │     └─dplyr:::mutate_cols(.data, dplyr_quosures(...), by)
       8. │       ├─base::withCallingHandlers(...)
       9. │       └─dplyr:::mutate_col(dots[[i]], data, mask, new_columns)
      10. │         └─mask$eval_all_mutate(quo)
      11. │           └─dplyr (local) eval()
      12. └─tidygraph::map_bfs_chr(...)
      13.   └─tidygraph::map_bfs(...)
      14.     └─tidygraph:::bfs_df(graph, root, mode, unreachable)
      15.       └─igraph::bfs(...)
      16.         └─lifecycle::deprecate_stop("2.2.0", "bfs(father = )", "bfs(parent = )")
      17.           └─lifecycle:::deprecate_stop0(msg)
      18.             └─rlang::cnd_signal(...)
     Execution halted
     ```

*   checking re-building of vignette outputs ... ERROR
     ```
     ...
      16.           └─lifecycle:::deprecate_stop0(msg)
     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     
     Error: processing vignette 'Edges.Rmd' failed with diagnostics:
     ℹ In argument: `Class = map_bfs_back_chr(...)`.
     Caused by error:
     ! The `father` argument of `bfs()` was deprecated in igraph 2.2.0 and is
       now defunct.
     ℹ Please use the `parent` argument instead.
     --- failed re-building ‘Edges.Rmd’
     
     --- re-building ‘Layouts.Rmd’ using rmarkdown
     --- finished re-building ‘Layouts.Rmd’
     
     --- re-building ‘Nodes.Rmd’ using rmarkdown
     --- finished re-building ‘Nodes.Rmd’
     
     --- re-building ‘tidygraph.Rmd’ using rmarkdown
     --- finished re-building ‘tidygraph.Rmd’
     
     SUMMARY: processing the following file failed:
       ‘Edges.Rmd’
     
     Error: Vignette re-building failed.
     Execution halted
     ```

## In both

*   checking compilation flags used ... NOTE
     ```
     Compilation used the following non-portable flag(s):
       ‘-Wdate-time’ ‘-Werror=format-security’ ‘-Wformat’
     ```

# glycoTraitR (1.0.0)

* GitHub: <https://github.com/matsui-lab/glycoTraitR>
* Email: <mailto:zhang.bingyuan.w8@f.mail.nagoya-u.ac.jp>
* GitHub mirror: <https://github.com/cran/glycoTraitR>

Run `revdepcheck::revdep_details(, "glycoTraitR")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     +   from = "pGlyco3",
     +   motifs = NULL,
     +   level = "protein",
     +   meta = meta_toyexample
     + )
     adding traits to the gpsm matrix
     Error:
     ! The `father` argument of `bfs()` was deprecated in igraph 2.2.0 and is
       now defunct.
     ℹ Please use the `parent` argument instead.
     Backtrace:
          ▆
       1. └─glycoTraitR::build_trait_se(...)
       2.   └─glycoTraitR:::annotate_traits_to_gpsm(gpsm, from, motifs)
       3.     └─pbapply::pblapply(glycan, get_trait_vector)
       4.       └─base::lapply(X, FUN, ...)
       5.         └─glycoTraitR (local) FUN(X[[i]], ...)
       6.           └─glycoTraitR::compute_glycan_traits(glycan_list, motifs)
       7.             └─glycoTraitR:::compute_structural_traits(tree)
       8.               └─glycoTraitR::build_glycan_igraph(tree)
       9.                 └─igraph::bfs(g0, root = "a", father = TRUE)
      10.                   └─lifecycle::deprecate_stop("2.2.0", "bfs(father = )", "bfs(parent = )")
      11.                     └─lifecycle:::deprecate_stop0(msg)
      12.                       └─rlang::cnd_signal(...)
     Execution halted
     ```

*   checking tests ... ERROR
     ```
     ...
        11.                     └─lifecycle:::deprecate_stop0(msg)
        12.                       └─rlang::cnd_signal(...)
       ── Error ('test-trait_workflow.R:57:3'): plot_trait_distribution returns ggplot objects ──
       <lifecycle_error_deprecated/defunctError/rlang_error/error/condition>
       Error: The `father` argument of `bfs()` was deprecated in igraph 2.2.0 and is now defunct.
       i Please use the `parent` argument instead.
       Backtrace:
            ▆
         1. └─glycoTraitR::build_trait_se(...) at test-trait_workflow.R:57:3
         2.   └─glycoTraitR:::annotate_traits_to_gpsm(gpsm, from, motifs)
         3.     └─pbapply::pblapply(glycan, get_trait_vector)
         4.       └─base::lapply(X, FUN, ...)
         5.         └─glycoTraitR (local) FUN(X[[i]], ...)
         6.           └─glycoTraitR::compute_glycan_traits(glycan_list, motifs)
         7.             └─glycoTraitR:::compute_structural_traits(tree)
         8.               └─glycoTraitR::build_glycan_igraph(tree)
         9.                 └─igraph::bfs(g0, root = "a", father = TRUE)
        10.                   └─lifecycle::deprecate_stop("2.2.0", "bfs(father = )", "bfs(parent = )")
        11.                     └─lifecycle:::deprecate_stop0(msg)
        12.                       └─rlang::cnd_signal(...)
       
       [ FAIL 12 | WARN 0 | SKIP 0 | PASS 55 ]
       Error:
       ! Test failures.
       Execution halted
     ```

*   checking re-building of vignette outputs ... ERROR
     ```
     ...
          ▆
       1. └─glycoTraitR::build_trait_se(...)
       2.   └─glycoTraitR:::annotate_traits_to_gpsm(gpsm, from, motifs)
       3.     └─pbapply::pblapply(glycan, get_trait_vector)
       4.       └─base::lapply(X, FUN, ...)
       5.         └─glycoTraitR (local) FUN(X[[i]], ...)
       6.           └─glycoTraitR::compute_glycan_traits(glycan_list, motifs)
       7.             └─glycoTraitR:::compute_structural_traits(tree)
       8.               └─glycoTraitR::build_glycan_igraph(tree)
       9.                 └─igraph::bfs(g0, root = "a", father = TRUE)
      10.                   └─lifecycle::deprecate_stop("2.2.0", "bfs(father = )", "bfs(parent = )")
      11.                     └─lifecycle:::deprecate_stop0(msg)
     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     
     Error: processing vignette 'quick_start.Rmd' failed with diagnostics:
     The `father` argument of `bfs()` was deprecated in igraph 2.2.0 and is
     now defunct.
     ℹ Please use the `parent` argument instead.
     --- failed re-building ‘quick_start.Rmd’
     
     SUMMARY: processing the following file failed:
       ‘quick_start.Rmd’
     
     Error: Vignette re-building failed.
     Execution halted
     ```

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

# GoodFitSBM (0.0.1)

* GitHub: <https://github.com/Roy-SR-007/GoodFitSBM>
* Email: <mailto:sohamghosh@tamu.edu>
* GitHub mirror: <https://github.com/cran/GoodFitSBM>

Run `revdepcheck::revdep_details(, "GoodFitSBM")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     ℹ The deprecated feature was likely used in the GoodFitSBM package.
       Please report the issue at <https://github.com/Roy-SR-007/GoodFitSBM/issues>.
     Warning: `get.edge.ids()` was deprecated in igraph 2.1.0.
     ℹ Please use `get_edge_ids()` instead.
     ℹ The deprecated feature was likely used in the GoodFitSBM package.
       Please report the issue at <https://github.com/Roy-SR-007/GoodFitSBM/issues>.
     Error:
     ! The `vp` argument of `get_edge_ids()` supplied as a matrix should be a
       n times 2 matrix, not 2 times n as of igraph 2.1.5.
     ℹ either transpose the matrix with t() or convert it to a data.frame with two
       columns.
     Backtrace:
          ▆
       1. └─GoodFitSBM::goftest_BetaSBM(adjsymm, C = class, numGraphs = 10)
       2.   └─GoodFitSBM::sample_a_move_BetaSBM(C, G)
       3.     └─GoodFitSBM:::Get.Next.Network(...)
       4.       └─GoodFitSBM:::Get.Move.beta.SBM(b, blocks = SBM.blocks, coin = beta.SBM.coin)
       5.         └─GoodFitSBM:::Get.Induced.Subgraph(g, v.block[[i]])
       6.           └─igraph::get.edge.ids(g, pairs)
       7.             └─igraph::get_edge_ids(...)
       8.               └─igraph:::el_to_vec(vp, call = rlang::caller_env())
       9.                 └─lifecycle::deprecate_stop(...)
      10.                   └─lifecycle:::deprecate_stop0(msg)
      11.                     └─rlang::cnd_signal(...)
     Execution halted
     ```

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

# handwriter (3.3.0)

* GitHub: <https://github.com/CSAFE-ISU/handwriter>
* Email: <mailto:srein@iastate.edu>
* GitHub mirror: <https://github.com/cran/handwriter>

Run `revdepcheck::revdep_details(, "handwriter")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     Skeletonizing writing...
     Splitting document into components...
     Merging nodes...
     Finding paths...
     Warning in igraph::graph_from_adjacency_matrix(unusedAdj, mode = "undirected") :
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
      1. └─handwriter::processHandwriting(csafe_document$thin, dim(csafe_document$image))
      2.   └─handwriter:::getPaths(comps = comps, dims = dims)
      3.     └─handwriter (local) getAllLoops(comps = comps, dims = dims)
      4.       └─handwriter (local) getLoopsForComponent(...)
      5.         └─igraph::graph_from_adjacency_matrix(unusedAdj, mode = "undirected")
      6.           └─cli::cli_abort(...)
      7.             └─rlang::abort(...)
     Execution halted
     ```

*   checking tests ... ERROR
     ```
     ...
        1. └─handwriter::processDocument(...) at test-process-writing.R:5:3
        2.   └─handwriter::processHandwriting(doc$thin, dim(doc$image))
        3.     └─handwriter:::getPaths(comps = comps, dims = dims)
        4.       └─handwriter (local) getAllLoops(comps = comps, dims = dims)
        5.         └─handwriter (local) getLoopsForComponent(...)
        6.           └─igraph::graph_from_adjacency_matrix(unusedAdj, mode = "undirected")
        7.             └─cli::cli_abort(...)
        8.               └─rlang::abort(...)
       ── Error ('test-process-writing.R:31:3'): processHandwriting works on w0016_s01_pLND_r01.png ──
       Error in `igraph::graph_from_adjacency_matrix(unusedAdj, mode = "undirected")`: The diagonal of `adjmatrix` must be even with `loops = "twice"`.
       i A diagonal entry counts each loop twice. Use `loops = "once"` if it is the number of loops.
       Backtrace:
           ▆
        1. └─handwriter::processHandwriting(actual$thin, dim(actual$image)) at test-process-writing.R:31:3
        2.   └─handwriter:::getPaths(comps = comps, dims = dims)
        3.     └─handwriter (local) getAllLoops(comps = comps, dims = dims)
        4.       └─handwriter (local) getLoopsForComponent(...)
        5.         └─igraph::graph_from_adjacency_matrix(unusedAdj, mode = "undirected")
        6.           └─cli::cli_abort(...)
        7.             └─rlang::abort(...)
       
       [ FAIL 2 | WARN 3781 | SKIP 25 | PASS 164 ]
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

# manynet (2.5.0)

* GitHub: <https://github.com/stocnet/manynet>
* Email: <mailto:james.hollway@graduateinstitute.ch>
* GitHub mirror: <https://github.com/cran/manynet>

Run `revdepcheck::revdep_details(, "manynet")` for more info

## Newly broken

*   checking tests ... ERROR
     ```
     ...
       Expected `unname(diag(as_matrix(looped)))` to equal `rep(1, 4)`.
       Differences:
         `actual`: 2.0 2.0 2.0 2.0
       `expected`: 1.0 1.0 1.0 1.0
       
       ── Failure ('test-modif_influence.R:17:3'): to_influence() keeps self-loops as self-weights ──
       Expected `W["A", "A"]` to equal `2/3`.
       Differences:
         `actual`: 0.80
       `expected`: 0.67
       
       
       [ FAIL 15 | WARN 4753 | SKIP 127 | PASS 9048 ]
       Error:
       ! Test failures.
       Warning messages:
       1: Calling `make_ring()` with positional or abbreviated arguments was deprecated
       in igraph 3.0.0.
       ℹ Detected call: make_ring(n, directed)
       ℹ Use instead: make_ring(n, directed = ) 
       2: The `attr` argument of `as_adjacency_matrix()` is deprecated as of igraph
       3.0.0.
       ℹ Please use the `weights` argument instead.
       ℹ `attr = NULL` becomes `weights = NA`, not `weights = NULL`. 
       Execution halted
     ```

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

# MetaNet (0.3.2)

* GitHub: <https://github.com/Asa12138/MetaNet>
* Email: <mailto:bfzede@gmail.com>
* GitHub mirror: <https://github.com/cran/MetaNet>

Run `revdepcheck::revdep_details(, "MetaNet")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     Running examples in ‘MetaNet-Ex.R’ failed
     The error most likely occurred in:
     
     > base::assign(".ptime", proc.time(), pos = "CheckExEnv")
     > ### Name: zp_analyse
     > ### Title: Zi-Pi calculate
     > ### Aliases: zp_analyse zp_plot
     > 
     > ### ** Examples
     > 
     > data("c_net")
     > module_detect(co_net) -> co_net_modu
     > zp_analyse(co_net_modu) -> co_net_modu
     Error in deter_role(x["Pi"], x["Zi"], backs) : object 'role' not found
     Calls: zp_analyse -> apply -> FUN -> deter_role
     Execution halted
     ```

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

# nat (1.8.26)

* GitHub: <https://github.com/natverse/nat>
* Email: <mailto:jefferis@gmail.com>
* GitHub mirror: <https://github.com/cran/nat>

Run `revdepcheck::revdep_details(, "nat")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     > hist(igraph::distances(ngw))
     > 
     > # converting back and forth between neurons and graphs
     > g=as.ngraph(Cell07PNs[[1]])
     > gstem=igraph::induced_subgraph(g, 1:10)
     > # this is fine
     > plot(gstem)
     > plot(as.neuron(gstem))
     Error:
     ! The `father` argument of `dfs()` was deprecated in igraph 2.2.0 and is
       now defunct.
     ℹ Please use the `parent` argument instead.
     Backtrace:
          ▆
       1. ├─base::plot(as.neuron(gstem))
       2. ├─nat::as.neuron(gstem)
       3. └─nat:::as.neuron.igraph(gstem)
       4.   └─nat:::as.neuron.ngraph(x, ...)
       5.     ├─nat::as.seglist(masterg <- x, origin = origin, Verbose = Verbose)
       6.     └─nat:::as.seglist.igraph(masterg <- x, origin = origin, Verbose = Verbose)
       7.       └─igraph::dfs(x, root = origin, father = TRUE, mode = "all")
       8.         └─lifecycle::deprecate_stop("2.2.0", "dfs(father = )", "dfs(parent = )")
       9.           └─lifecycle:::deprecate_stop0(msg)
      10.             └─rlang::cnd_signal(...)
     Execution halted
     ```

*   checking tests ... ERROR
     ```
     ...
         7.       └─igraph::dfs(x, root = origin, father = TRUE, mode = "all")
         8.         └─lifecycle::deprecate_stop("2.2.0", "dfs(father = )", "dfs(parent = )")
         9.           └─lifecycle:::deprecate_stop0(msg)
        10.             └─rlang::cnd_signal(...)
       ── Error ('test-seglist.R:13:3'): convert graph to seglist ─────────────────────
       <lifecycle_error_deprecated/defunctError/rlang_error/error/condition>
       Error: The `father` argument of `dfs()` was deprecated in igraph 2.2.0 and is
       now defunct.
       ℹ Please use the `parent` argument instead.
       Backtrace:
           ▆
        1. ├─testthat::expect_equal(as.seglist(g), sl) at test-seglist.R:13:3
        2. │ └─testthat::quasi_label(enquo(object), label)
        3. │   └─rlang::eval_bare(expr, quo_get_env(quo))
        4. ├─nat::as.seglist(g)
        5. └─nat:::as.seglist.igraph(g)
        6.   └─igraph::dfs(x, root = origin, father = TRUE, mode = "all")
        7.     └─lifecycle::deprecate_stop("2.2.0", "dfs(father = )", "dfs(parent = )")
        8.       └─lifecycle:::deprecate_stop0(msg)
        9.         └─rlang::cnd_signal(...)
       
       [ FAIL 38 | WARN 3 | SKIP 6 | PASS 585 ]
       Error:
       ! Test failures.
       Execution halted
     ```

*   checking re-building of vignette outputs ... ERROR
     ```
     ...
     Backtrace:
          ▆
       1. ├─base::subset(n1, X > 240)
       2. └─nat:::subset.neuron(n1, X > 240)
       3.   └─nat::prune_vertices(x, r, invert = !invert, ...)
       4.     ├─nat::as.neuron(as.ngraph(dg), ...)
       5.     └─nat:::as.neuron.ngraph(as.ngraph(dg), ...)
       6.       ├─nat::as.seglist(masterg <- x, origin = origin, Verbose = Verbose)
       7.       └─nat:::as.seglist.igraph(masterg <- x, origin = origin, Verbose = Verbose)
       8.         └─igraph::dfs(x, root = origin, father = TRUE, mode = "all")
       9.           └─lifecycle::deprecate_stop("2.2.0", "dfs(father = )", "dfs(parent = )")
      10.             └─lifecycle:::deprecate_stop0(msg)
     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     
     Error: processing vignette 'neurons-intro.Rmd' failed with diagnostics:
     The `father` argument of `dfs()` was deprecated in igraph 2.2.0 and is
     now defunct.
     ℹ Please use the `parent` argument instead.
     --- failed re-building ‘neurons-intro.Rmd’
     
     SUMMARY: processing the following file failed:
       ‘neurons-intro.Rmd’
     
     Error: Vignette re-building failed.
     Execution halted
     ```

## Newly fixed

*   checking for detritus in the temp directory ... NOTE
     ```
     Found the following files/directories:
       ‘org.chromium.Chromium.8lzHiF’
     ```

# nethist (1.2.0)

* GitHub: <https://github.com/EnigmaSong/nethist>
* Email: <mailto:youngseok.song@mail.wvu.edu>
* GitHub mirror: <https://github.com/cran/nethist>

Run `revdepcheck::revdep_details(, "nethist")` for more info

## Newly broken

*   checking tests ... ERROR
     ```
     ...
        2. │ └─base::withCallingHandlers(...)
        3. └─testthat::expect_no_error(...)
       ── Failure ('test_netsummary_plot.R:18:12'): netsummary_plot with igraph object ──
       Expected `{ ... }` not to throw any errors.
       Actually got a <simpleError> with message:
         A is not a simple graph. All non-zero entries must be 1 (binary adjacency matrix).
       Backtrace:
           ▆
        1. ├─base::suppressMessages(...) at test_netsummary_plot.R:18:12
        2. │ └─base::withCallingHandlers(...)
        3. └─testthat::expect_no_error(...)
       ── Failure ('test_netsummary_plot.R:23:12'): netsummary_plot with sparse matrix object ──
       Expected `{ ... }` not to throw any errors.
       Actually got a <simpleError> with message:
         A is not a simple graph. All non-zero entries must be 1 (binary adjacency matrix).
       Backtrace:
           ▆
        1. ├─base::suppressMessages(...) at test_netsummary_plot.R:23:12
        2. │ └─base::withCallingHandlers(...)
        3. └─testthat::expect_no_error(...)
       
       [ FAIL 5 | WARN 1 | SKIP 1 | PASS 393 ]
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

# netrics (1.2.0)

* GitHub: <https://github.com/stocnet/netrics>
* Email: <mailto:james.hollway@graduateinstitute.ch>
* GitHub mirror: <https://github.com/cran/netrics>

Run `revdepcheck::revdep_details(, "netrics")` for more info

## Newly broken

*   checking tests ... ERROR
     ```
     ...
         'test-member_nodes.R:8:7'
       • grepl("tie_is_imbalanced", fn) && ob == "twomode" is TRUE (1):
         'test-mark_ties.R:5:7'
       • grepl("triad", fn) && is_twomode(data_objs[[ob]]) is TRUE (1):
         'test-motif_net.R:6:7'
       • grepl("triad|dyad", fn) && is_twomode(data_objs[[ob]]) is TRUE (2):
         'test-motif_nodes.R:5:7', 'test-motif_nodes.R:5:7'
       
       ══ Failed tests ════════════════════════════════════════════════════════════════
       ── Failure ('test-member_community.R:65:3'): every k-capable algorithm returns exactly k communities ──
       Expected the warnings raised to match regexp "communities".
       Actual text:
       x | 
       Backtrace:
           ▆
        1. ├─testthat::expect_s3_class(...) at test-member_community.R:65:3
        2. │ └─testthat::quasi_label(enquo(object))
        3. │   └─rlang::eval_bare(expr, quo_get_env(quo))
        4. └─netrics:::expect_snet_warn(...)
        5.   └─testthat::expect_match(...) at ./helper-netrics.R:28:3
       
       [ FAIL 1 | WARN 2762 | SKIP 38 | PASS 5891 ]
       Error:
       ! Test failures.
       Execution halted
     ```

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

# optbdmaeAT (1.0.2)

* Email: <mailto:diboobayu@gmail.com>
* GitHub mirror: <https://github.com/cran/optbdmaeAT>

Run `revdepcheck::revdep_details(, "optbdmaeAT")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     > ### Name: graphoptbd.mae
     > ### Title: Creates the graphical layout of resultant optimal design
     > ### Aliases: graphoptbd.mae
     > ### Keywords: Graphical layout
     > 
     > ### ** Examples
     > 
     >     ##To create the graphical layout of the D-optimal block design
     >     ##obtained using the treatment exchange algorithm for 
     >     trt.N <- 10  #Number of treatments
     >     blk.N <- 10  #Number of blocks
     >     theta <- 0.2 #theta value 
     >     OptdesF <- rbind(1:10, c(2:10,1)) #D-optimal design (loop design)
     > 
     >     graphoptbd.mae(trt.N = 10, blk.N = 10, theta = 0.2, OptdesF, Optcrit = "D", cbVal2 = 0)
     Error:
     ! `tkplot()` was deprecated in igraph 3.0.0 and is now defunct.
     Backtrace:
         ▆
      1. └─optbdmaeAT::graphoptbd.mae(...)
      2.   └─igraph::tkplot(...)
      3.     └─lifecycle::deprecate_stop("3.0.0", "tkplot()")
      4.       └─lifecycle:::deprecate_stop0(msg)
      5.         └─rlang::cnd_signal(...)
     Execution halted
     ```

# optrcdmaeAT (1.0.1)

* Email: <mailto:diboobayu@gmail.com>
* GitHub mirror: <https://github.com/cran/optrcdmaeAT>

Run `revdepcheck::revdep_details(, "optrcdmaeAT")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     > 
     > ### ** Examples
     > 
     >     ##To create the graphical layout of the D-optimal row-column design
     >     ##obtained using the treatment exchange algorithm for 
     >     
     >     trt.N <- 10  #Number of treatments
     >     
     >     col.N <- 10  #Number of arrays
     >     
     >     theta <- 0.2 #theta value 
     >     
     >     OptdesF <- rbind(1:10, c(2:10, 1)) #D-optimal design (loop design)
     > 
     >     graphoptrcd.mae(trt.N = 10, col.N = 10, theta = 0.2, OptdesF, Optcrit = "D", cbVal2 = 0)
     Error:
     ! `tkplot()` was deprecated in igraph 3.0.0 and is now defunct.
     Backtrace:
         ▆
      1. └─optrcdmaeAT::graphoptrcd.mae(...)
      2.   └─igraph::tkplot(...)
      3.     └─lifecycle::deprecate_stop("3.0.0", "tkplot()")
      4.       └─lifecycle:::deprecate_stop0(msg)
      5.         └─rlang::cnd_signal(...)
     Execution halted
     ```

# PANR (1.58.0)

* Email: <mailto:xin_wang@hms.harvard.edu>
* GitHub mirror: <https://github.com/cran/PANR>

Run `revdepcheck::revdep_details(, "PANR")` for more info

## Newly broken

*   checking whether package ‘PANR’ can be installed ... WARNING
     ```
     Found the following significant warnings:
       Warning: `graph.empty()` was deprecated in igraph 2.1.0.
     See ‘<lib>/PANR.Rcheck/00install.out’ for details.
     ```

## In both

*   checking sizes of PDF files under ‘inst/doc’ ... WARNING
     ```
       ‘gs+qpdf’ made some significant size reductions:
          compacted ‘PANR-Vignette.pdf’ from 708Kb to 367Kb
       consider running tools::compactPDF(gs_quality = "ebook") on these files,
       or build the source package with --compact-vignettes=both
     ```

*   checking R code for possible problems ... NOTE
     ```
     SNR2p,BetaMixture-numeric_Or_integer: no visible global function
       definition for ‘runif’
     SNR2p,BetaMixture-numeric_Or_integer: no visible global function
       definition for ‘pbeta’
     p2SNR,BetaMixture-numeric_Or_integer: no visible global function
       definition for ‘qbeta’
     Undefined global functions or variables:
       pbeta qbeta runif
     Consider adding
       importFrom("stats", "pbeta", "qbeta", "runif")
     to your NAMESPACE file.
     ```

*   checking Rd files ... NOTE
     ```
     ...
            |                                                      ^
     checkRd: (-1) buildPAN.Rd:27: Lost braces
         27 | a logical value to switch on (if \code{TRUE}) or off {if \code{FALSE}} detailed
            |                                                      ^
     checkRd: (-1) exportPAN.Rd:34: Lost braces
         34 | a logical value to switch on (if \code{TRUE}) or off {if \code{FALSE}} detailed
            |                                                      ^
     checkRd: (-1) fitBM.Rd:28: Lost braces
         28 | a logical value to switch on (if \code{TRUE}) or off {if \code{FALSE}} detailed
            |                                                      ^
     checkRd: (-1) fitNULL.Rd:37: Lost braces
         37 | a logical value to switch on (if \code{TRUE}) or off {if \code{FALSE}} detailed
            |                                                      ^
     checkRd: (-1) infer.Rd:27: Lost braces
         27 | a logical value to switch on (if \code{TRUE}) or off {if \code{FALSE}} detailed
            |                                                      ^
     checkRd: (-1) pvclustModule.Rd:38: Lost braces
         38 | a logical value to switch on (if \code{TRUE}) or off {if \code{FALSE}} detailed
            |                                                      ^
     checkRd: (-1) viewNestedModules.Rd:30: Lost braces
         30 | a logical value to switch on (if \code{TRUE}) or off {if \code{FALSE}} detailed
            |                                                      ^
     checkRd: (-1) viewPAN.Rd:33: Lost braces
         33 | a logical value to switch on (if \code{TRUE}) or off {if \code{FALSE}} detailed
            |                                                      ^
     ```

# phyloseq (1.56.0)

* GitHub: <https://github.com/joey711/phyloseq>
* Email: <mailto:joey711@gmail.com>
* GitHub mirror: <https://github.com/cran/phyloseq>

Run `revdepcheck::revdep_details(, "phyloseq")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     > data(enterotype)
     > plot_net(enterotype, color="SeqTech", maxdist = 0.3)
     Warning: `graph.data.frame()` was deprecated in igraph 2.0.0.
     ℹ Please use `graph_from_data_frame()` instead.
     ℹ The deprecated feature was likely used in the phyloseq package.
       Please report the issue at <https://github.com/joey711/phyloseq/issues>.
     > plot_net(enterotype, color="SeqTech", maxdist = 0.3, laymeth = "auto")
     Warning: `layout.auto()` was deprecated in igraph 2.0.0.
     ℹ Please use `layout_nicely()` instead.
     ℹ The deprecated feature was likely used in the phyloseq package.
       Please report the issue at <https://github.com/joey711/phyloseq/issues>.
     > plot_net(enterotype, color="SeqTech", maxdist = 0.3, laymeth = "svd")
     Error:
     ! `layout.svd()` was deprecated in igraph 2.1.0 and is now defunct.
     ℹ Please use `layout_with_fr()` instead.
     Backtrace:
         ▆
      1. └─phyloseq::plot_net(...)
      2.   └─phyloseq (local) vertex_layout(LinksData0, physeq, type, available_layouts[[laymeth]])
      3.     ├─data.table::data.table(...)
      4.     └─igraph (local) laymeth(g, ...)
      5.       └─lifecycle::deprecate_stop("2.1.0", "layout.svd()", "layout_with_fr()")
      6.         └─lifecycle:::deprecate_stop0(msg)
      7.           └─rlang::cnd_signal(...)
     Execution halted
     ```

## In both

*   checking for hidden files and directories ... NOTE
     ```
     Found the following hidden files and directories:
       .travis.yml
     These were most likely included in error. See section ‘Package
     structure’ in the ‘Writing R Extensions’ manual.
     ```

*   checking top-level files ... NOTE
     ```
     Non-standard files/directories found at top level:
       ‘README.html’ ‘TODO.txt’
     ```

*   checking R code for possible problems ... NOTE
     ```
     Found if() conditions comparing class() to string:
     File ‘phyloseq/R/IO-methods.R’: if (class(tree) == "phylo") ...
     File ‘phyloseq/R/network-methods.R’: if (class(distance) == "dist") ...
     File ‘phyloseq/R/network-methods.R’: if (class(distance) == "character") ...
     File ‘phyloseq/R/network-methods.R’: if (class(distance) == "dist") ...
     File ‘phyloseq/R/network-methods.R’: if (class(distance) == "character") ...
     File ‘phyloseq/R/ordination-methods.R’: if (class(distance) == "character") ...
     File ‘phyloseq/R/plot-methods.R’: if (class(DF[, key.var]) == "factor") ...
     Use inherits() (or maybe is()) instead.
     ```

*   checking Rd line widths ... NOTE
     ```
     ...
          p0 = plot_heatmap(gpac, sample.label="SampleType", taxa.label="Family", taxa.order="Phylum", sample.order="SampleType")
          p1 = plot_heatmap(gpac, method=NULL, sample.label="SampleType", taxa.label="Family", taxa.order="Phylum", sample.order="SampleType")
          # Example: Order matters. Random ordering of OTU indices is difficult to interpret, even with structured sample order
          plot_heatmap(gpac, method=NULL, sample.label="SampleType", taxa.label="Family", taxa.order=rando, sample.order="SampleType")
          plot_heatmap(gpac, taxa.order="Family", sample.order="SampleType", first.taxa="546313", first.sample="NP2")
          plot_heatmap(gpac, sample.label="SampleType", taxa.label="Family", taxa.order="Family", sample.order="SampleType", first.taxa="546313", ... [TRUNCATED]
     
     Rd file 'plot_richness.Rd':
       \examples lines wider than 100 characters:
          plot_richness(GlobalPatterns, x="SampleType", measures=c("Chao1", "ACE", "InvSimpson"), nrow=3, sortby = "Chao1")
     
     Rd file 'prune_samples-methods.Rd':
       \examples lines wider than 100 characters:
           # (p <- plot_tree(GP.chl, color="SampleType", shape="Family", label.tips="Genus", size="abundance"))
     
     Rd file 'tip_glom.Rd':
       \examples lines wider than 100 characters:
          plot_tree(tip_glom(esophagus, h=0.2), label.tips="taxa_names", size="abundance", title="After tip_glom()")
     
     Rd file 'tree_layout.Rd':
       \examples lines wider than 100 characters:
          p0 = ggplot(treeSegs0$edgeDT, edgeMap) + geom_segment() + geom_segment(vertMap, data=treeSegs0$vertDT)
          p1 = ggplot(treeSegs1$edgeDT, edgeMap) + geom_segment() + geom_segment(vertMap, data=treeSegs1$vertDT)
     
     These lines will be truncated in the PDF manual.
     ```

*   checking Rd cross-references ... NOTE
     ```
     Found the following Rd file(s) with Rd \link{} targets missing package
     anchors:
       UniFrac-methods.Rd: foreach-package
       distance.Rd: designdist
       import_biom.Rd: foreach
       import_qiime_otu_tax.Rd: foreach-package
       import_uparse.Rd: data.table
       ordinate.Rd: cca, rda
       phyloseq.Rd: ape-package
       plot_bar.Rd: melt, ggplot, qplot
       plot_heatmap.Rd: log_trans, ggplot
       plot_net.Rd: igraph-package, ggplot, ggsave
       plot_network.Rd: ggplot
       plot_ordination.Rd: ggplot
       plot_richness.Rd: ggplot
       plot_scree.Rd: ggplot
       plot_tree.Rd: ape, ggplot, plot.phylo
       subset_ord_plot.Rd: ggplot
       tree_layout.Rd: data.table, ape-package
     Please provide package anchors for all Rd \link{} targets not in the
     package itself and the base packages.
     ```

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

# R6causal (0.8.3)

* Email: <mailto:juha.karvanen@iki.fi>
* GitHub mirror: <https://github.com/cran/R6causal>

Run `revdepcheck::revdep_details(, "R6causal")` for more info

## Newly broken

*   checking whether package ‘R6causal’ can be installed ... WARNING
     ```
     Found the following significant warnings:
       Warning: `set.edge.attribute()` was deprecated in igraph 2.0.0.
       Warning: `induced.subgraph()` was deprecated in igraph 2.0.0.
       Warning: `get.vertex.attribute()` was deprecated in igraph 2.0.0.
     See ‘<lib>/R6causal.Rcheck/00install.out’ for details.
     ```

## In both

*   checking re-building of vignette outputs ... WARNING
     ```
     Error(s) in re-building vignettes:
       ...
     --- re-building ‘using_R6causal.Rmd’ using rmarkdown
     ! LaTeX Error: File `lmodern.sty' not found.
     
     ! Emergency stop.
     <read *> 
     
     Error: processing vignette 'using_R6causal.Rmd' failed with diagnostics:
     LaTeX failed to compile using_R6causal.tex. See https://yihui.org/tinytex/r/#debugging for debugging tips. See using_R6causal.log for more info.
     --- failed re-building ‘using_R6causal.Rmd’
     
     SUMMARY: processing the following file failed:
       ‘using_R6causal.Rmd’
     
     Error: Vignette re-building failed.
     Execution halted
     ```

# scistreer (1.2.1)

* GitHub: <https://github.com/kharchenkolab/scistreer>
* Email: <mailto:tgaoteng@gmail.com>
* GitHub mirror: <https://github.com/cran/scistreer>

Run `revdepcheck::revdep_details(, "scistreer")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     ℹ Please use the `parent` argument instead.
     Backtrace:
          ▆
       1. ├─scistreer::annotate_tree(tree_small, P_small)
       2. │ └─scistreer::mut_to_tree(gtree, mut_nodes)
       3. │   └─... %>% ...
       4. ├─dplyr::mutate(., GT = ifelse(GT == "" & !is.na(site), site, GT))
       5. ├─dplyr::mutate(...)
       6. ├─tidygraph:::mutate.tbl_graph(...)
       7. │ └─tidygraph::mutate_as_tbl(.data, !!!dot)
       8. │   ├─dplyr::mutate(d_tmp, ...)
       9. │   └─dplyr:::mutate.data.frame(d_tmp, ...)
      10. │     └─dplyr:::mutate_cols(.data, dplyr_quosures(...), by)
      11. │       ├─base::withCallingHandlers(...)
      12. │       └─dplyr:::mutate_col(dots[[i]], data, mask, new_columns)
      13. │         └─mask$eval_all_mutate(quo)
      14. │           └─dplyr (local) eval()
      15. ├─base::unlist(...)
      16. └─tidygraph::map_bfs(...)
      17.   └─tidygraph:::bfs_df(graph, root, mode, unreachable)
      18.     └─igraph::bfs(...)
      19.       └─lifecycle::deprecate_stop("2.2.0", "bfs(father = )", "bfs(parent = )")
      20.         └─lifecycle:::deprecate_stop0(msg)
      21.           └─rlang::cnd_signal(...)
     Execution halted
     ```

## In both

*   checking whether package ‘scistreer’ can be installed ... WARNING
     ```
     Found the following significant warnings:
       'Rcpp:::LdFlags' has not been needed since 2013 (!!) and may get removed in 2027. Please update your 'Makevars'.
       'RcppLdFlags' has not been needed since 2013 (!!) and may get removed in 2027. Please update your 'Makevars'.
     See ‘<lib>/scistreer.Rcheck/00install.out’ for details.
     ```

*   checking dependencies in R code ... NOTE
     ```
     Namespace in Imports field not imported from: ‘Rcpp’
       All declared Imports should be used.
     ```

*   checking compilation flags used ... NOTE
     ```
     Compilation used the following non-portable flag(s):
       ‘-Wdate-time’ ‘-Werror=format-security’ ‘-Wformat’
     ```

# SEMgraph (1.2.4)

* GitHub: <https://github.com/fernandoPalluzzi/SEMgraph>
* Email: <mailto:barbara.tarantino01@universitadipavia.it>
* GitHub mirror: <https://github.com/cran/SEMgraph>

Run `revdepcheck::revdep_details(, "SEMgraph")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     Warning: vertex attribute color contains NAs. Replacing with default value 1
     > plot(dag0$dag.old, layout=layout.circle, main = "Inferred old edges")
     Warning: vertex attribute color contains NAs. Replacing with default value 1
     > plot(dag0$dag.new, layout=layout.circle, main = "Inferred new edges")
     Warning: vertex attribute color contains NAs. Replacing with default value 1
     > par(old.par)
     > 
     > # Four DAG estimation
     > dag1 <- SEMdag(ig, X, LO="TO")
     WARNING: input graph is not acyclic !
      Applying graph -> DAG conversion...
     DAG conversion : TRUE
     Node Linear Ordering with TO setting
     
     Warning in check.penalty.factor(penalty.factor, nvars) :
       values for penalty.factor must be between 0 and Inf; negative values set to zero
     > dag2 <- SEMdag(ig, X, LO="TL")
     WARNING: input graph is not acyclic !
      Applying graph -> DAG conversion...
     DAG conversion : TRUE
     Node Linear Ordering with TL setting
     
     Error in l2[[L]] : subscript out of bounds
     Calls: SEMdag -> getParents -> buildLevels
     Execution halted
     ```

# sfclust (1.1.1)

* GitHub: <https://github.com/ErickChacon/sfclust>
* Email: <mailto:erick.chaconmontalvan@wur.nl>
* GitHub mirror: <https://github.com/cran/sfclust>

Run `revdepcheck::revdep_details(, "sfclust")` for more info

## Newly broken

*   checking tests ... ERROR
     ```
     ...
       `expected@x`: 1.00 1.00 1.00 1.00 1.00 1.00 1.00 1.00 1.00 1.00            ...
       
       ── Failure ('test-generate-clusters.R:158:3'): genclust: stars with raster ─────
       Expected `as_adjacency_matrix(clust$mst)` to equal `as(A, "generalMatrix")`.
       Differences:
         `actual@x`: 0.77 0.77 0.07 0.07 0.13 0.76 0.54 0.40 0.54 0.44 and 12 more...
       `expected@x`: 1.00 1.00 1.00 1.00 1.00 1.00 1.00 1.00 1.00 1.00            ...
       
       ── Failure ('test-generate-clusters.R:180:3'): genclust: stars with raster and NA cells ──
       Expected `as_adjacency_matrix(clust$graph)` to equal `as(A, "generalMatrix")`.
       Differences:
         `actual@x`: 0.46 0.17 0.31 0.46 0.17 0.15 0.35 0.31 0.35 0.19 and 20 more...
       `expected@x`: 1.00 1.00 1.00 1.00 1.00 1.00 1.00 1.00 1.00 1.00            ...
       
       ── Failure ('test-generate-clusters.R:186:3'): genclust: stars with raster and NA cells ──
       Expected `as_adjacency_matrix(clust$mst)` to equal `as(A, "generalMatrix")`.
       Differences:
         `actual@x`: 0.46 0.17 0.46 0.17 0.15 0.35 0.35 0.19 0.00 0.15 and 12 more...
       `expected@x`: 1.00 1.00 1.00 1.00 1.00 1.00 1.00 1.00 1.00 1.00            ...
       
       
       [ FAIL 11 | WARN 0 | SKIP 8 | PASS 119 ]
       Error:
       ! Test failures.
       Execution halted
     ```

# slingshot (2.20.0)

* GitHub: <https://github.com/kstreet13/slingshot>
* Email: <mailto:street.kelly@gmail.com>
* GitHub mirror: <https://github.com/cran/slingshot>

Run `revdepcheck::revdep_details(, "slingshot")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     > u <- matrix(rpois(140*50, 5), nrow = 50)
     > sce <- SingleCellExperiment(assays = list(counts = u), 
     +                             reducedDims = SimpleList(PCA = rd),
     +                             colData = data.frame(clus = cl))
     > sce <- slingshot(sce, clusterLabels = 'clus', reducedDim = 'PCA')
     Warning: `graph.adjacency()` was deprecated in igraph 2.0.0.
     ℹ Please use `graph_from_adjacency_matrix()` instead.
     ℹ The deprecated feature was likely used in the TrajectoryUtils package.
       Please report the issue at <https://github.com/LTLA/TrajectoryUtils/issues>.
     Warning: `minimum.spanning.tree()` was deprecated in igraph 2.0.0.
     ℹ Please use `mst()` instead.
     ℹ The deprecated feature was likely used in the TrajectoryUtils package.
       Please report the issue at <https://github.com/LTLA/TrajectoryUtils/issues>.
     Warning: `get.edge.ids()` was deprecated in igraph 2.1.0.
     ℹ Please use `get_edge_ids()` instead.
     ℹ The deprecated feature was likely used in the TrajectoryUtils package.
       Please report the issue at <https://github.com/LTLA/TrajectoryUtils/issues>.
     Warning: `delete.edges()` was deprecated in igraph 2.0.0.
     ℹ Please use `delete_edges()` instead.
     ℹ The deprecated feature was likely used in the TrajectoryUtils package.
       Please report the issue at <https://github.com/LTLA/TrajectoryUtils/issues>.
     Error in vapply(forest, function(tree) { : values must be length 1,
      but FUN(X[[1]]) result is length 0
     Calls: slingshot ... getLineages -> getLineages -> getLineages -> .local -> vapply
     Execution halted
     ```

*   checking tests ... ERROR
     ```
     ...
         9.         └─slingshot::getLineages(...)
        10.           └─slingshot (local) .local(data, clusterLabels, ...)
        11.             └─base::vapply(...)
       ── Error ('test_slingshot.R:795:5'): conversion functions work as expected ─────
       Error in `vapply(forest, function(tree) {     if (length(igraph::V(tree)) == 1) {         return(names(igraph::V(tree)))     }     if (any(start.clus %in% names(igraph::V(tree)))) {         return(start.clus[start.clus %in% names(igraph::V(tree))][1])     }     adj <- igraph::as_adjacency_matrix(tree, sparse = FALSE)     leaves <- rownames(adj)[rowSums(adj) == 1]     avg.lineage.length <- vapply(leaves, function(l) {         ends <- leaves[leaves != l]         paths <- igraph::shortest_paths(tree, from = l, to = ends, mode = "out", output = "vpath")$vpath         mean(vapply(paths, length, 0))     }, 0)     return(names(avg.lineage.length)[which.max(avg.lineage.length)]) }, FUN.VALUE = "")`: values must be length 1,
        but FUN(X[[1]]) result is length 0
       Backtrace:
            ▆
         1. ├─slingshot::slingshot(sce, reducedDim = "PCA", clusterLabels = cl) at test_slingshot.R:795:5
         2. └─slingshot::slingshot(sce, reducedDim = "PCA", clusterLabels = cl)
         3.   └─slingshot (local) .local(data, clusterLabels, ...)
         4.     ├─slingshot::slingshot(...)
         5.     └─slingshot::slingshot(...)
         6.       └─slingshot (local) .local(data, clusterLabels, ...)
         7.         ├─slingshot::getLineages(...)
         8.         └─slingshot::getLineages(...)
         9.           ├─slingshot::getLineages(...)
        10.           └─slingshot::getLineages(...)
        11.             └─slingshot (local) .local(data, clusterLabels, ...)
        12.               └─base::vapply(...)
       
       [ FAIL 12 | WARN 4 | SKIP 0 | PASS 39 ]
       Error:
       ! Test failures.
       Execution halted
     ```

*   checking re-building of vignette outputs ... ERROR
     ```
     ...
       2. └─slingshot::slingshot(sce, clusterLabels = "GMM", reducedDim = "PCA")
       3.   └─slingshot (local) .local(data, clusterLabels, ...)
       4.     ├─slingshot::slingshot(...)
       5.     └─slingshot::slingshot(...)
       6.       ├─slingshot::slingshot(...)
       7.       └─slingshot::slingshot(...)
       8.         └─slingshot (local) .local(data, clusterLabels, ...)
       9.           ├─slingshot::getLineages(...)
      10.           └─slingshot::getLineages(...)
      11.             ├─slingshot::getLineages(...)
      12.             └─slingshot::getLineages(...)
      13.               └─slingshot (local) .local(data, clusterLabels, ...)
      14.                 └─base::vapply(...)
     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     
     Error: processing vignette 'vignette.Rmd' failed with diagnostics:
     values must be length 1,
      but FUN(X[[1]]) result is length 0
     --- failed re-building ‘vignette.Rmd’
     
     SUMMARY: processing the following files failed:
       ‘conditionsVignette.Rmd’ ‘vignette.Rmd’
     
     Error: Vignette re-building failed.
     Execution halted
     ```

## In both

*   checking Rd files ... NOTE
     ```
     ...
     checkRd: (-1) getCurves.Rd:99-100: Lost braces in \itemize; \value handles \item{}{} directly
     checkRd: (-1) getCurves.Rd:101-102: Lost braces in \itemize; \value handles \item{}{} directly
     checkRd: (-1) newSlingshotDataSet.Rd:58: Lost braces in \itemize; meant \describe ?
     checkRd: (-1) newSlingshotDataSet.Rd:59-60: Lost braces in \itemize; meant \describe ?
     checkRd: (-1) newSlingshotDataSet.Rd:61-62: Lost braces in \itemize; meant \describe ?
     checkRd: (-1) newSlingshotDataSet.Rd:63-64: Lost braces in \itemize; meant \describe ?
     checkRd: (-1) newSlingshotDataSet.Rd:65-66: Lost braces in \itemize; meant \describe ?
     checkRd: (-1) newSlingshotDataSet.Rd:69-71: Lost braces in \itemize; meant \describe ?
     checkRd: (-1) newSlingshotDataSet.Rd:72-75: Lost braces in \itemize; meant \describe ?
     checkRd: (-1) newSlingshotDataSet.Rd:76-80: Lost braces in \itemize; meant \describe ?
     checkRd: (-1) newSlingshotDataSet.Rd:81-88: Lost braces in \itemize; meant \describe ?
     checkRd: (-1) newSlingshotDataSet.Rd:89-93: Lost braces in \itemize; meant \describe ?
     checkRd: (-1) slingParams.Rd:25-27: Lost braces in \itemize; \value handles \item{}{} directly
     checkRd: (-1) slingParams.Rd:28-29: Lost braces in \itemize; \value handles \item{}{} directly
     checkRd: (-1) slingParams.Rd:30-31: Lost braces in \itemize; \value handles \item{}{} directly
     checkRd: (-1) slingParams.Rd:32-33: Lost braces in \itemize; \value handles \item{}{} directly
     checkRd: (-1) slingParams.Rd:34-36: Lost braces in \itemize; \value handles \item{}{} directly
     checkRd: (-1) slingParams.Rd:37-38: Lost braces in \itemize; \value handles \item{}{} directly
     checkRd: (-1) slingParams.Rd:42-44: Lost braces in \itemize; \value handles \item{}{} directly
     checkRd: (-1) slingParams.Rd:45-48: Lost braces in \itemize; \value handles \item{}{} directly
     checkRd: (-1) slingParams.Rd:49-53: Lost braces in \itemize; \value handles \item{}{} directly
     checkRd: (-1) slingParams.Rd:54-61: Lost braces in \itemize; \value handles \item{}{} directly
     checkRd: (-1) slingParams.Rd:62-66: Lost braces in \itemize; \value handles \item{}{} directly
     checkRd: (-1) slingParams.Rd:67-68: Lost braces in \itemize; \value handles \item{}{} directly
     checkRd: (-1) slingParams.Rd:68-70: Lost braces in \itemize; \value handles \item{}{} directly
     ```

*   checking Rd cross-references ... NOTE
     ```
     Found the following Rd file(s) with Rd \link{} targets missing package
     anchors:
       SlingshotDataSet-class.Rd: PseudotimeOrdering
       embedCurves.Rd: PseudotimeOrdering
       getCurves.Rd: SingleCellExperiment, PseudotimeOrdering
       getLineages.Rd: SingleCellExperiment, PseudotimeOrdering
       slingBranchGraph.Rd: PseudotimeOrdering, SingleCellExperiment
       slingBranchID.Rd: PseudotimeOrdering, SingleCellExperiment
       slingshot.Rd: SingleCellExperiment, PseudotimeOrdering
     Please provide package anchors for all Rd \link{} targets not in the
     package itself and the base packages.
     ```

# SpaDES.core (3.2.1)

* GitHub: <https://github.com/PredictiveEcology/SpaDES.core>
* Email: <mailto:eliot.mcintire@canada.ca>
* GitHub mirror: <https://github.com/cran/SpaDES.core>

Run `revdepcheck::revdep_details(, "SpaDES.core")` for more info

## Newly broken

*   checking tests ... ERROR
     ```
     ...
       Error in `if (grepl("In .+:", w$message)) {     warningSplitOnColon(w)     invokeRestart("muffleWarning") }`: the condition has length > 1
       Backtrace:
            ▆
         1. ├─SpaDES.core::simInit() at test-Copy.R:4:3
         2. ├─SpaDES.core::simInit()
         3. │ ├─SpaDES.core::simInit(...)
         4. │ └─SpaDES.core::simInit(...)
         5. │   ├─base::withCallingHandlers(...)
         6. │   └─SpaDES.core:::resolveDepsRunInitIfPoss(...)
         7. │     ├─SpaDES.core::.depsLoadOrder(sim, depsGr)
         8. │     └─SpaDES.core::.depsLoadOrder(sim, depsGr)
         9. │       └─igraph::topo_sort(simGraph, "out")
        10. │         └─lifecycle::deprecate_soft(...)
        11. │           └─lifecycle:::deprecate_warn0(...)
        12. │             ├─base::withRestarts(...)
        13. │             │ └─base (local) withOneRestart(expr, restarts[[1L]])
        14. │             │   └─base (local) doWithOneRestart(return(expr), restart)
        15. │             └─base::signalCondition(wrn)
        16. └─SpaDES.core (local) `<fn>`(`<lfcycl__>`)
       
       [ FAIL 1 | WARN 0 | SKIP 180 | PASS 1443 ]
       Error:
       ! Test failures.
       Execution halted
       Ran 1/1 deferred expressions
     ```

# specr (1.1.0)

* GitHub: <https://github.com/masurp/specr>
* Email: <mailto:phil.masur@gmail.com>
* GitHub mirror: <https://github.com/cran/specr>

Run `revdepcheck::revdep_details(, "specr")` for more info

## Newly broken

*   checking tests ... ERROR
     ```
     ...
       
       Models fitted based on 32 specifications
       Number of cores used: 1 
       
       Descriptive summary of the specification curve:
       
        median  mad  min  max  q25 q75
          0.44 0.26 0.16 0.66 0.23 0.6
       boundary (singular) fit: see help('isSingular')
       boundary (singular) fit: see help('isSingular')
       [ FAIL 1 | WARN 0 | SKIP 4 | PASS 273 ]
       
       ══ Skipped tests (4) ═══════════════════════════════════════════════════════════
       • On CRAN (4): 'test-infer_curve.R:136:3', 'test-infer_curve.R:224:3',
         'test-specr.R:60:3', 'test-specr.R:174:3'
       
       ══ Failed tests ════════════════════════════════════════════════════════════════
       ── Failure ('test-deprecated.R:44:3'): the plot functions still work ───────────
       Expected `deprecations(p <- plot_decisiontree(results_old))` to have length 1.
       Actual length: 2.
       
       [ FAIL 1 | WARN 0 | SKIP 4 | PASS 273 ]
       Error:
       ! Test failures.
       Execution halted
     ```

# tidygraph (1.3.1)

* GitHub: <https://github.com/thomasp85/tidygraph>
* Email: <mailto:thomasp85@gmail.com>
* GitHub mirror: <https://github.com/cran/tidygraph>

Run `revdepcheck::revdep_details(, "tidygraph")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     Caused by error:
     ! The `father` argument of `bfs()` was deprecated in igraph 2.2.0 and is
       now defunct.
     ℹ Please use the `parent` argument instead.
     Backtrace:
          ▆
       1. ├─... %>% ...
       2. ├─dplyr::mutate(...)
       3. ├─tidygraph:::mutate.tbl_graph(...)
       4. │ └─tidygraph::mutate_as_tbl(.data, !!!dot)
       5. │   ├─dplyr::mutate(d_tmp, ...)
       6. │   └─dplyr:::mutate.data.frame(d_tmp, ...)
       7. │     └─dplyr:::mutate_cols(.data, dplyr_quosures(...), by)
       8. │       ├─base::withCallingHandlers(...)
       9. │       └─dplyr:::mutate_col(dots[[i]], data, mask, new_columns)
      10. │         └─mask$eval_all_mutate(quo)
      11. │           └─dplyr (local) eval()
      12. └─tidygraph::map_bfs_dbl(...)
      13.   └─tidygraph::map_bfs(...)
      14.     └─tidygraph:::bfs_df(graph, root, mode, unreachable)
      15.       └─igraph::bfs(...)
      16.         └─lifecycle::deprecate_stop("2.2.0", "bfs(father = )", "bfs(parent = )")
      17.           └─lifecycle:::deprecate_stop0(msg)
      18.             └─rlang::cnd_signal(...)
     Execution halted
     ```

*   checking tests ... ERROR
     ```
     ...
        8.         └─lifecycle:::deprecate_stop0(msg)
        9.           └─rlang::cnd_signal(...)
       ── Error ('test-search.R:9:3'): search returns correct type ────────────────────
       <dplyr:::mutate_error/rlang_error/error/condition>
       Error in `mutate(d_tmp, ...)`: i In argument: `val = fn`.
       Caused by error:
       ! The `father` argument of `bfs()` was deprecated in igraph 2.2.0 and is now defunct.
       i Please use the `parent` argument instead.
       ── Error ('test-search.R:22:3'): search returns correct length ─────────────────
       <dplyr:::mutate_error/rlang_error/error/condition>
       Error in `mutate(d_tmp, ...)`: i In argument: `val = fn`.
       Caused by error:
       ! The `father` argument of `bfs()` was deprecated in igraph 2.2.0 and is now defunct.
       i Please use the `parent` argument instead.
       ── Error ('test-search.R:36:3'): search returns correct length ─────────────────
       <dplyr:::mutate_error/rlang_error/error/condition>
       Error in `mutate(d_tmp, ...)`: i In argument: `val = fn`.
       Caused by error:
       ! The `father` argument of `bfs()` was deprecated in igraph 2.2.0 and is now defunct.
       i Please use the `parent` argument instead.
       
       [ FAIL 6 | WARN 146 | SKIP 1 | PASS 423 ]
       Error:
       ! Test failures.
       Execution halted
     ```

## In both

*   checking DESCRIPTION meta-information ... NOTE
     ```
       Missing dependency on R >= 4.1.0 because package code uses the pipe
       |> or function shorthand \(...) syntax added in R 4.1.0.
       File(s) using such syntax:
         ‘iterate.Rd’ ‘random_walk_rank.Rd’
     ```

*   checking compilation flags used ... NOTE
     ```
     Compilation used the following non-portable flag(s):
       ‘-Wdate-time’ ‘-Werror=format-security’ ‘-Wformat’
     ```

# TSCAN (1.50.0)

* Email: <mailto:zji4@jhu.edu>
* GitHub mirror: <https://github.com/cran/TSCAN>

Run `revdepcheck::revdep_details(, "TSCAN")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     > ### Title: TSCANorder
     > ### Aliases: TSCANorder
     > 
     > ### ** Examples
     > 
     > data(lpsdata)
     > procdata <- preprocess(lpsdata)
     > lpsmclust <- exprmclust(procdata)
     Warning: `graph.adjacency()` was deprecated in igraph 2.0.0.
     ℹ Please use `graph_from_adjacency_matrix()` instead.
     ℹ The deprecated feature was likely used in the TSCAN package.
       Please report the issue to the authors.
     Warning: `minimum.spanning.tree()` was deprecated in igraph 2.0.0.
     ℹ Please use `mst()` instead.
     ℹ The deprecated feature was likely used in the TSCAN package.
       Please report the issue to the authors.
     > TSCANorder(lpsmclust)
     Warning: `get.shortest.paths()` was deprecated in igraph 2.0.0.
     ℹ Please use `shortest_paths()` instead.
     ℹ The deprecated feature was likely used in the TSCAN package.
       Please report the issue to the authors.
     Error in apply(cludist, 1, which.min) : 
       dim(X) must have a positive length
     Calls: TSCANorder -> internalorderfunc -> apply
     Execution halted
     ```

*   checking re-building of vignette outputs ... ERROR
     ```
     ...
       ...
     --- re-building ‘TSCAN.Rnw’ using knitr
     
     Quitting from TSCAN.Rnw:69-72 [unnamed-chunk-4]
     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     <error/rlang_error>
     Error in `apply()`:
     ! dim(X) must have a positive length
     ---
     Backtrace:
         x
      1. \-TSCAN::TSCANorder(lpsmclust)
      2.   \-TSCAN (local) internalorderfunc(MSTorder, 1)
      3.     \-base::apply(cludist, 1, which.min)
     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     
     Error: processing vignette 'TSCAN.Rnw' failed with diagnostics:
     dim(X) must have a positive length
     --- failed re-building ‘TSCAN.Rnw’
     
     SUMMARY: processing the following file failed:
       ‘TSCAN.Rnw’
     
     Error: Vignette re-building failed.
     Execution halted
     ```

## In both

*   checking R code for possible problems ... NOTE
     ```
     exprmclust: no visible global function definition for ‘dist’
     plotmclust: no visible binding for global variable ‘pca_dim_1’
     plotmclust: no visible binding for global variable ‘pca_dim_2’
     plotmclust: no visible binding for global variable ‘sample_name’
     preprocess: no visible global function definition for ‘dist’
     Undefined global functions or variables:
       dist pca_dim_1 pca_dim_2 sample_name
     Consider adding
       importFrom("stats", "dist")
     to your NAMESPACE file.
     ```

*   checking Rd line widths ... NOTE
     ```
     Rd file 'orderscore.Rd':
       \examples lines wider than 100 characters:
          subpopulation <- data.frame(cell = colnames(procdata), sub = ifelse(grepl("Unstimulated",colnames(procdata)),0,1), stringsAsFactors = F ... [TRUNCATED]
     
     These lines will be truncated in the PDF manual.
     ```

*   checking Rd cross-references ... NOTE
     ```
     Found the following Rd file(s) with Rd \link{} targets missing package
     anchors:
       mapCellsToEdges.Rd: SummarizedExperiment-class,
         SingleCellExperiment-class, assays, reducedDims, graph,
         DataFrame-class
       orderCells.Rd: DataFrame-class, graph, PseudotimeOrdering-class,
         pathStats, cellData, metadata
       perCellEntropy.Rd: SummarizedExperiment-class
       quickPseudotime.Rd: SummarizedExperiment-class,
         SingleCellExperiment-class, assays, reducedDims, List-class, graph,
         PseudotimeOrdering-class
       reportEdges.Rd: SummarizedExperiment-class,
         SingleCellExperiment-class, assays, reducedDims, graph
       testPseudotime.Rd: SummarizedExperiment-class,
         PseudotimeOrdering-class, pathStat, DataFrame-class
     Please provide package anchors for all Rd \link{} targets not in the
     package itself and the base packages.
     ```

# vkR (0.2)

* GitHub: <https://github.com/Dementiy/vkR>
* Email: <mailto:dementiy@yandex.ru>
* GitHub mirror: <https://github.com/cran/vkR>

Run `revdepcheck::revdep_details(, "vkR")` for more info

## Newly broken

*   checking dependencies in R code ... WARNING
     ```
     Missing or unexported object: ‘igraph::get.edge’
     ```

# wdnet (1.2.4)

* Email: <mailto:yelie.yuan@gmail.com>
* GitHub mirror: <https://github.com/cran/wdnet>

Run `revdepcheck::revdep_details(, "wdnet")` for more info

## Newly broken

*   checking tests ... ERROR
     ```
     ...
       Component "assortcoef": Component "outin": Mean relative difference: 0.07398271
       Component "assortcoef": Component "inout": Mean relative difference: 0.2124229
       Component "assortcoef": Component "inin": Mean relative difference: 1.189848
       Component "netwk": Component "edgelist": Mean relative difference: 0.8303969
       Backtrace:
           ▆
        1. └─wdnet (local) my_expect_true(nstep = nstep, control = control, directed = TRUE) at test-rewire.R:108:3
        2.   └─testthat::expect_equal(ret1, ret2) at test-rewire.R:98:5
       ── Failure ('test-rewire.R:100:5'): rewire ─────────────────────────────────────
       Expected `ret1` to equal `ret4`.
       Differences:
       Component "assortcoef": Component "outout": Mean relative difference: 0.04105655
       Component "assortcoef": Component "outin": Mean relative difference: 0.07398271
       Component "assortcoef": Component "inout": Mean relative difference: 0.2124229
       Component "assortcoef": Component "inin": Mean relative difference: 1.189848
       Component "netwk": Component "edgelist": Mean relative difference: 0.8303969
       Backtrace:
           ▆
        1. └─wdnet (local) my_expect_true(nstep = nstep, control = control, directed = TRUE) at test-rewire.R:108:3
        2.   └─testthat::expect_equal(ret1, ret4) at test-rewire.R:100:5
       
       [ FAIL 8 | WARN 2 | SKIP 0 | PASS 79 ]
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

