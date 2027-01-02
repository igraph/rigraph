<!-- NEWS.md is maintained by https://fledge.cynkra.com, contributors should not edit this file -->

# igraph 2.99.99.9068

## Bug fixes

- `V()` and `E()` no longer leak memory when called repeatedly on the same graph (#288, #3279).

- Isomorphism functions accept string and factor colors (#3260, #3275).

- `evcent()` and `centralization.evcent()` warn that `scale` is ignored (#3265, #3274).

- `read_graph()`, `write_graph()` and `max_cliques(file = )` expand `~` instead of copying through a temporary file (#3273).

## Features

- Setting the `return.vs.es` option to `FALSE` is soft-deprecated (#3283).

- Breaking change: `cluster_spinglass()` rejects directed graphs with the original implementation and with `vertex` (#3272).

## Documentation

- `write_graph()` documents how missing values in numeric and logical attributes are written (@szhorvat, #3134).

- The isomorphism help pages now state that the VF2 algorithm supports only simple graphs (@szhorvat, #3270).

- Fix dead and outdated links to outside sites (@szhorvat, #3269).

- Fix formulas that showed LaTeX code or duplicated text in terminal help (@szhorvat, #3268).

- Correct the description of the forest fire model in `sample_forestfire()` (@szhorvat, #3267).

- Correct outdated argument and function names in help pages and the introduction vignettes (@szhorvat, #3266).

- Clarify the `eigen_centrality()` help page and correct the scores documented for directed acyclic graphs (@szhorvat, #3264).

- `sample_sphere_volume()` no longer claims to sample from the surface of the sphere (@szhorvat, #3263).

- State that edge order is not guaranteed when creating graphs from matrices (@szhorvat, #3258).

## Refactoring

- Internal code no longer sets `return.vs.es` temporarily (#3282).

## Performance

- Cli printing formats only the edges it shows, and styles attribute names once per summary (#3286).

- `E()` builds the vertex-name labels of edges lazily (#3281).

- Build lists of edge sequences in one C pass via `create_es_list()` (#3280).

- Indexing a vertex or edge sequence computes only the attributes the index refers to (#3284).

- Printing a large graph, vertex sequence or edge sequence formats only the lines it shows (#3285).

## Breaking changes

- Breaking change: `cluster_spinglass()` rejects directed graphs with the original implementation and with `vertex` (#3272).


# igraph 2.99.99.9067

## Bug fixes

- Let a callback call igraph again (#253, #2851).

- `write_graph()` warns when it skips attributes that GraphML, GML and DOT cannot store (#1847, #3257).

- Legacy abbreviated arguments are recovered again when a new argument shares their prefix (#3259).

## Features

- `read_graph()` and `write_graph()` guess the format from the file extension (#511, #3256).

- `as_edgelist()` gains `flat` argument to return the edges as a vector suitable for `make_graph()` (#864, #2440).

- `graph_from_data_frame(vertex_ids = TRUE)` reads numeric vertex IDs, so `as_data_frame(what = "both")` round-trips unnamed graphs (#223, #2923).

## Chore

- Auto-update from GitHub Actions (#3261).

## Documentation

- Document isomorphism functions that return a mapping, the vertex order of `make_lattice()`, `make_()`/`sample_()` in the generators article, and fill values in `add_edges()` (#588, #1651, #3078, #3255).

## Performance

- `as_adjacency_matrix(sparse = FALSE)` builds weighted matrices directly in C (#3254).


# igraph 2.99.99.9066

## Bug fixes

- C library is now 1.0.1-572-g42c54e925.

- `betweenness()` and `edge_betweenness()` ignore edges with infinite weight, as the distance functions do; scores were wrong before unless a finite `cutoff` was used.

- `cluster_edge_betweenness()` and `cluster_walktrap()` error on infinite edge weights; before, they returned meaningless communities, and `cluster_walktrap()` occasionally crashed.

- `transitivity(type = "local")`, and `type = "barrat"` without weights, no longer read or write out of bounds when `vertices` holds 100 or more vertices, which could crash R.


# igraph 2.99.99.9065

## Bug fixes

- `"a|b"` edge selectors work on graphs without vertex names, pick the lowest edge ID among parallel edges, and give `Invalid edge names` for missing vertices (#3228, #3235).

- `local_scan(weighted = TRUE)` accepts `weights` for a graph without a `weight` attribute; `?is_weighted` and the main vignette explain the `weights` convention (#1810, #3233).

- Generated C glue initializes an optional in/out matrix passed as `NULL` (#3168, #3234).

- Breaking change: `voronoi_cells()` membership and DIMACS `source`/`target` are one-based; `realize_bipartite_degseq()` gives its first partition `type = FALSE` (#3209, #3216).

- `k_shortest_paths()`, `graph_center()`, `max_degree()` and `voronoi_cells()` error on unused arguments in `...`, and the `min_cut()`, `vertex_connectivity()` and `edge_connectivity()` error for a lone `source` or `target` states the rule correctly (#3206, #3229).

- Sparse `alpha_centrality()` and `power_centrality()` accept a `weights` vector on graphs with loops, `as.dendrogram()` and `as.hclust()` work for edgeless graphs with at least two vertices, `local_scan()` no longer warns, `split_join_distance()` accepts character memberships, and `dominator_tree()$dom` is `NaN` for unreachable vertices (#3205, #3220).

- `component_distribution()`, `degree_distribution()`, `subgraph_centrality()`, `alpha_centrality()`, `farthest_vertices()` and `layout_components()` work on the null graph, and `local_scan()` accepts `weights = NA` (#3211, #3221).

- `graphlet_proj()` errors on invalid or `NULL` `cliques` instead of crashing, and uses the given `mu` again (#3198, #3226).

- Functions that take a single vertex, such as `subcomponent()`, `max_flow()` and `random_walk()`, error on a negative vertex ID instead of silently using another vertex (#3215, #3230).

- `"from|to"` edge selectors error for non-existent edges and match either orientation in undirected graphs (#3203, #3218).

- `print()` handles `NA` vertex names and 0-vertex graphs, `igraph_options("<name>")` returns the current value, `sir` summaries work for short epidemics, and `g$attr <- NULL` removes the attribute (#3207, #3222).

- `graph_from_adjacency_matrix(add_rownames = NULL)`, `with_vertex_()`/`with_edge_()`/`with_graph_()` with local variables, and graph attributes of `make_full_bipartite_graph()` and `make_wheel()` (#3204, #3223).

- `graph_from_biadjacency_matrix()` honours `multiple = FALSE` for sparse input, and weighted dense `as_biadjacency_matrix()` sums parallel edges (#3201, #3217).

- `write_graph()` keeps `NA` in integer attributes and writes logical attributes containing `NA` as numeric; `"min"`/`"max"` attribute combinations return `NA` wherever it is (#3202, #3219).

- `read_graph()` and `write_graph()` work with connections, `write_graph(format = "leda")` no longer warns by default, and `sample_grg()` validates its arguments (#3208, #3224).

- `isomorphisms()` now returns mappings from `graph1` to `graph2` instead of their inverse, and `subgraph_isomorphisms(algorithm = "vf2", callback = )` calls the callback (#3199, #3225).

- `sample_cit_types()`, `sample_cit_cit_types()`, `cit_types()` and `cit_cit_types()` work again with their default `types` and `pref` (#3200, #3231).

- Corrupted graph objects raise a clean error instead of an assertion failure when their native pointer is restored (#829, #3212).

- `write_graph()` no longer crashes when the LGL output file cannot be opened, or when DIMACS `source`/`target` are missing (#1023, #3197, #3192).

- `disjoint_union()` no longer warns about duplicate vertex names when combining named and unnamed graphs (#3195).

- `union()`, `intersection()`, `difference()` and `compose()` handle graphs with numeric vertex names (#3193).

- `as.dendrogram()`, `as.hclust()`, `ape::as.phylo()` and `plot_dendrogram()` now error for `cluster_leading_eigen()` results instead of drawing a wrong dendrogram (#3213).

- `c()` on vertex or edge sequences from different graphs now gives a single, well-formed warning (#3214).

- `shortest_paths()`, `dfs()` and other single-vertex arguments now error when given several or negative vertex IDs (#699, #3210).

- igraph builds again with LLVM flang (e.g. the CRAN/R-hub clang23 platform) (#2929, #3194).

- `layout_with_lgl()` no longer produces tangled layouts with its default parameters (@szhorvat, #3170).

- `weights = NA` is no longer ignored in `cluster_louvain()`, `cluster_leading_eigen()`, `cluster_optimal()`, `laplacian_matrix()`, `modularity_matrix()` and `graphlet_proj()`; `stochastic_matrix()` and `subgraph_centrality()` gain `weights` (@szhorvat, #3158).

- `cluster_leiden()` no longer uses edge weights when `weights = NA`, nor a `weight` vertex attribute; it now supports directed graphs and the `"ER"` objective function (@szhorvat, #3157).

- `sample_pa_age()` now warns when `zero_age_appeal`, `deg_coef` or `age_coef` is ignored because `time_window` is given (@szhorvat, #3152).

- `sample_last_cit()` and `last_cit()` default `agebins` to a valid number of bins (#1676, #3141).

- `chung_lu()`, `sample_chung_lu()` and `make_graph()` no longer silently swallow extra arguments (#3139).

- Changing a graph with `[<-` handles parallel edges, negative and logical indices, and vectors of values (#3086).

- Reading a graph with `[` agrees with `as_adjacency_matrix()` for parallel edges, loops and weights (#3085).

- `graph_from_adjacency_matrix()` gives the same graph for sparse and dense input (#3099, #3112).

- `vertex_attr<-` and `edge_attr<-` with the deprecated `index` argument work when called from package code (#3172).

- `sample_pref()` and `pref()` with `fixed_sizes = TRUE` and the default `type_dist` split the vertices into near-equal groups (#3167).

- `as_adj_list()` and `as_adj_edge_list()` list a loop of a directed graph twice with `mode = "all"`, as `degree()` counts it (#3111).

- `membership()` fallback for hierarchical communities, and `probe1` handling in `bipartite_projection()` (#3164).

- `layout_with_drl(use_seed = TRUE, dim = 3)` without `seed` no longer fails (#3163).

## Features

- Breaking change: Passing `scale` to `centr_eigen()` and `centr_eigen_tmax()` is an error (#3156).

- `eigen_centrality()`, `centr_eigen()` and `centr_eigen_tmax()` take `mode` instead of `directed` (#3146, #3150).

- `sample_sbm()` and `sbm()` default `n` to the sum of `block_sizes` (#3145).

- Warn when a constructor relies on its directed default (#3144).

- Warn when a directed graph relies on the default `mode = "all"` (#3143).

- Clique and independent-set bounds default to `0` and `Inf` (#3142).

- Breaking change: `sample_spanning_tree()` defaults to `vertex = NULL`, meaning no vertex (#1572, #3140).

- Breaking change: An adjacency matrix counts a loop of an undirected graph twice by default, so that its row sums are the degrees (#3113).

- Breaking change: Without an edge attribute, `g[i, j] <- k` gives the cell `k` edges, so `g[i, j] <- g[i, j]` keeps the graph (#3087).

- `betweenness()` and `edge_betweenness()` gain `sources` and `targets` for subset betweenness; `edge_betweenness()` gains `normalized` (#3162).

- `edge_density()` gains a `weights` argument for computing the weighted density (@szhorvat, #3153).

- `cluster_spinglass()` accepts disconnected graphs, rejects self-loops, and keeps ignoring edge directions with the original implementation (#3165).

- `girth()` uses the standard term "cycle" instead of "circle" for its argument and in its result (@szhorvat, #3147).

- Breaking change: Rename the plot scale helpers to `vertex_color_scale()`, `vertex_size_scale()`, `edge_color_scale()` and `edge_width_scale()` (#3171).

- Breaking change: Remove deprecated `estimate_betweenness()`, `estimate_edge_betweenness()`, `estimate_closeness()` (#3122, #3124).

## Chore

- Auto-update from GitHub Actions (#3236).

- Require rlang \>= 1.2.0, which exports `check_string()` and `check_number_whole()` (#3232).

- Auto-update from GitHub Actions (#3188).

- Auto-update from GitHub Actions (#3186).

- Auto-update from GitHub Actions (#3189).

- Auto-update from GitHub Actions (#3190).

- Auto-update from GitHub Actions (#3177).

- Auto-update from GitHub Actions (#3178).

## Documentation

- Document that `weights = NA` ignores the `weight` edge attribute (#3196).

- Update `layout_as_tree()`, `vertex_connectivity()`, `sample_pref()`, `read_graph()`, flow and `sample_growing()` docs for the current C core (#3161).

- Fix the `motifs()` callback example so that it stops after 5 motifs (#3128).

## Refactoring

- Call generated `_impl()` functions instead of hand-written glue where possible (#2562).

- `betweenness()` uses the C core's normalization (@szhorvat, #3121).

## Testing

- Pass `directed` in the `sample_pa_age()` ignored-arguments test (#3173).

- Add regression tests for recent igraph C core fixes (#3166).

## Breaking changes

- Breaking change: `voronoi_cells()` membership and DIMACS `source`/`target` are one-based; `realize_bipartite_degseq()` gives its first partition `type = FALSE` (#3209, #3216).

- Breaking change: Passing `scale` to `centr_eigen()` and `centr_eigen_tmax()` is an error (#3156).

- Breaking change: `sample_spanning_tree()` defaults to `vertex = NULL`, meaning no vertex (#1572, #3140).

- Breaking change: An adjacency matrix counts a loop of an undirected graph twice by default, so that its row sums are the degrees (#3113).

- Breaking change: Without an edge attribute, `g[i, j] <- k` gives the cell `k` edges, so `g[i, j] <- g[i, j]` keeps the graph (#3087).

- Breaking change: Rename the plot scale helpers to `vertex_color_scale()`, `vertex_size_scale()`, `edge_color_scale()` and `edge_width_scale()` (#3171).

- Breaking change: Remove deprecated `estimate_betweenness()`, `estimate_edge_betweenness()`, `estimate_closeness()` (#3122, #3124).


# igraph 2.99.99.9064

## Bug fixes

- C library is now 1.0.1-556-gfee4c9b78.

- `cluster_spinglass()` received a series of upstream fixes (igraph/igraph#3075):
  - Disconnected graphs are supported; graphs with at least two vertices and no edges are still rejected.
  - Parallel edges are no longer dropped.
  - The reported `modularity` is the value of the optimized objective function, which is not always a modularity.
  - With `algorithm = "orig"`, the starting temperature is raised when needed, and `spins = 2` no longer hangs on very small graphs.
  - `parupdate = TRUE` with `update_rule = "config"` uses correct community strengths.
  - With `algorithm = "neg"`, very small weights (total below 0.001) no longer switch to a wrong null model.
  - With `vertex`, the given vertex is always part of the returned community.
  - Inputs that were silently mishandled now raise an error: self-loops; `update_rule = "simple"` or `"random"` with `vertex` or with `algorithm = "neg"`; negative weights with `vertex`; non-finite or all-zero weights; non-finite `gamma` or `gamma_minus`, negative `gamma_minus`; `cool_fact = 0` with positive temperatures; infinite `start_temp`.
  - Results for a given seed differ from earlier versions.

- `layout_as_tree()` no longer takes exponential time on some graphs, handles `mode = "in"` with several roots, and rejects invalid `root` IDs and negative `rootlevel`. When `root` is empty, roots are chosen by lowest eccentricity for graphs with fewer than 500 vertices and by highest degree for larger graphs (this was reversed); layouts may differ.

- `layout_with_sugiyama()` without `layers` assigns layers of directed graphs with at most 1000 vertices so that edge spans are minimized, as intended; layouts may differ.


# igraph 2.99.99.9063

## Bug fixes

- C library is now 1.0.1-520-g039bd820d.

- `st_cuts()` and `st_min_cuts()` no longer recurse infinitely on graphs with more than 32 vertices.

- `make_star(1)` and `make_wheel(1)` return the singleton graph instead of the null graph.

- `cohesive_blocks()` finds all cohesive blocks, and only maximal ones.

- `cluster_fast_greedy()` considers the last merge when choosing the membership, and returns `NaN` modularity when all weights are zero.

- `sample_growing()` with `citation = FALSE` can choose vertex 1 as an edge target.

- `layout_with_drl()` no longer reads out of bounds, no longer moves vertices outside the allowed area, uses current positions in its last stage, validates starting coordinates, and computes vertex density correctly in 3D.

- `layout_with_lgl()` fixes vertex placement and no longer adds duplicate edges.

- `layout_with_fr()`: the grid variant rebuilds its grid every iteration and no longer skips neighbouring cells; with `dim = 3`, forces on disconnected graphs are fixed.

- `layout_with_sugiyama()` fixes edge routing in some multi-component graphs and barycenters of vertices without neighbours.

- `write_graph(format = "leda")` writes boolean attributes correctly, no longer writes incorrect reversal edges, and no longer writes comment lines.

- `read_graph(format = "ncol")` keeps trailing predefined vertices.

- `min_cut()` handles zero-capacity cuts in undirected graphs and no longer ignores errors on directed graphs; flow and cut functions validate capacities.

- `vertex_connectivity()` returns 0 for the null and singleton graphs.

- `max_bipartite_match()`, `is_matching()` and `is_max_matching()` require `types` (and `weights`) of exactly the right length.

- `subgraph_isomorphic(method = "lad")` validates `domains`.

- `page_rank()` with `personalized` no longer fails on the null graph.

## Performance

- `vertex_connectivity()`, `cohesive_blocks()`, `is_mutual()`, `is_simple()`, `any_multiple()`, `count_multiple()` and `which_multiple()` are faster.

- `layout_with_drl()` uses less memory; `layout_with_sugiyama()` is faster on graphs with many components.

- Adding and deleting edges or vertices rebuilds the edge index in fewer passes.


# igraph 2.99.99.9062

## Bug fixes

- `distances()` with `mode = "in"` no longer rejects repeated `vertices` when Johnson's algorithm is used (@szhorvat, #3132).

- `max_cliques()` no longer uses the wrong vertices when `subset` and `file` are given together (@szhorvat, #3136).

- Printing cohesive blocks no longer shows `NA`s for graphs with fewer than 10 vertices (@szhorvat, #3135).

- Self-loops are no longer cut off at the border of `plot()` (@szhorvat, #3138).


# igraph 2.99.99.9061

## Bug fixes

- `distances()` and `shortest_paths()` treat any all-NA `weights` as unweighted (#3127).

## Documentation

- Add an example to `consensus_tree()` (#3129).


# igraph 2.99.99.9060

## Bug fixes

- Scalar logical and integer arguments reject `NA` (#3123).

## Documentation

- Use a colorblind-friendly palette for travel times in the paths article (#3079, #3125).


# igraph 2.99.99.9059

## Bug fixes

- The C library is now igraph 1.0.1-424-g33e045c61.

- `sample_pref()` with `fixed_sizes = TRUE` now fails when the group sizes in `type_dist` are not whole numbers. Before, it truncated them, so with sizes such as `0.29 * 100` some vertices got no type and no edges.

- `write_graph(format = "gml")` prints non-integer `id` values with full precision in its warning, so a value like `1.0000000000000002` no longer appears as `1`.

## Performance

- `layout_with_kk()` is faster, by up to about 30% depending on the compiler and optimization level.

- Creating graphs, adding and deleting edges, and deleting vertices are faster on large graphs.

# igraph 2.99.99.9058

## Bug fixes

- `mst()` no longer triggers the `subgraph_from_edges()` argument-rename deprecation (#3117).

- `igraph_version()` returns its result visibly again (#3033, #3104).

### series

- Report a forward ready to cut over after a landing (#3096).

## Features

- Breaking change: `cluster_edge_betweenness()` treats `weights` as strengths and gains `lengths` (#3083, #3103).

## Documentation

### series

- Bump the version after a landing as fledge allows, and keep fledge off meanwhile (#3097).

## Testing

- Scrub the source location in the hub_and_authority_scores_impl() snapshots (#3110).

- Seed the LAD time.limit tests with igraph_local_seed() and use algorithm (#3098).

## Breaking changes

- Breaking change: `cluster_edge_betweenness()` treats `weights` as strengths and gains `lengths` (#3083, #3103).


# igraph 2.99.99.9057

## Bug fixes

- The bundled C library is now igraph 1.0.1-414-gcec76114e, with these fixes:

  - `graph_from_adjacency_matrix()` with a dense matrix, `mode = "plus"` and `diag = "twice"` creates as many self-loops as the diagonal entry says, and with `weighted` gives them the diagonal entry as weight. Previously, it created half as many and rejected odd entries, or gave half the weight (igraph/igraph#3118).

  - `spectrum()`, `embed_adjacency_matrix()` and `embed_laplacian_matrix()` count each self-loop of an undirected graph twice on the diagonal of the adjacency matrix. Their results change for such graphs; `embed_laplacian_matrix()` previously did not decompose the Laplacian.

  - `write_graph(format = "dot")` quotes string attribute values such as `"192.168.0.1"` or `"-abc"`, and `-Inf`, so that Graphviz can read the file, and omits `NA` and `NaN` numeric attribute values.
    It warns once per attribute, naming it, instead of once per vertex or edge, when it converts a logical attribute to numbers or skips an attribute of an unsupported type.

  - `make_graph()` with a named graph and `write_graph(format = "dot")` compare names and keywords independently of the locale, for example in a Turkish locale.


# igraph 2.99.99.9056

## Breaking changes

- The bundled C library is now igraph 1.0 (1.0.1-396-gd97545e77), replacing igraph 0.10.
  Exported functions keep their arguments and, apart from the changes below, their results:

  - Some randomized functions, such as `sample_islands()`, `layout_with_gem()` and `layout_with_dh()`, give different results than with igraph 0.10, even with the same seed.

  - `graph_from_adjacency_matrix()` and `graph_from_biadjacency_matrix()` create the edges of a dense matrix column by column instead of row by row.

  - `cluster_infomap()` uses the Infomap 2.8 implementation and can return different partitions and code lengths.

  - `eigen_centrality()`, `centr_eigen()`, `hits_scores()`, `hub_score()` and `authority_score()` warn when the scores are not meaningful: for graphs without edges or with all-zero weights, for graphs that are not (strongly) connected, and for undirected graphs passed to `hits_scores()`.

  - `hits_scores()` on a graph without edges returns an eigenvalue of 0 instead of `NaN`; the scores remain 1.

## Lifecycle

- `hits_scores(normalized = FALSE)` is superseded: the C core always scales the largest score to one, and the unit-length scaling is now done in R, with unchanged results.

## Chore

- Make David Schoch the maintainer (#3076).

- Unflavor what the flavor reached after the seed, and land with the series' current version prefix (#3080).


# igraph 2.99.99.9055

## Bug fixes

- Error messages that referred to renamed or undefined arguments (#3075).

## Chore

- Breaking change: Make argument deprecations from before igraph 2.2.0 defunct (#3067).

- Breaking change: Remove 132 deprecated functions that no reverse dependency uses (#3066).

## Documentation

- Add topic vignettes (#3034).

## Breaking changes

- Breaking change: Make argument deprecations from before igraph 2.2.0 defunct (#3067).

- Breaking change: Remove 132 deprecated functions that no reverse dependency uses (#3066).


# igraph 2.99.99.9054

## Bug fixes

### flavor

- Rename the package in the pkgdown articles too (#3062).

- Write GML without explicit vertex IDs (@LeonidasZhak, #2710, #2745).

### series

- Read the GitHub repository out of a remote URL with BSD sed too (#3059).

### tools

- Categorize two functions igraph C 1.0 adds (#3060).

## Performance

- Speed up `read_graph()` and `write_graph()` for `~` paths, URLs and connections (@ptweezy, #3011).

## Testing

- Normalize the package name in the new deprecation snapshots (#3061).

- Use renamed arguments in `ego()` and `shortest_paths()` tests (#3058).

- Record legacy-matrix deprecation snapshots under lifecycle errors (#3056).


# igraph 2.99.99.9053

## Bug fixes

- Ignore stored zeros in sparse adjacency (@j-stroey, #3010, #3012).

- Sample_pa_age() out-degree args, component_distribution(mul.size), shortest_paths(inbound.edges), sample_traits\*() return value (#3053).

- Keep numeric and factor vertex names in vertex sequences returned by `max_cliques()`, `ego()` and similar functions (#3052).

- Clearer migration deprecation messages (detected call and headline) (#3051).

### series

- Run copied and sibling scripts under the running bash (#3050).

## Features

- Refactor and extend `plot.igraph()` with new features (#2711).

- Add `equal_graphs()` to compare graphs regardless of vertex and edge order (#349, #2922).

## Chore

- Use released roxygen2 that has the roclet fix now (#3054).

- Pass explicit vertex-pair vectors in internal edge callers (#2954).

## Refactoring

- Rename algorithm-selection arguments to `algorithm` and measure selection to `measure` (#2932, #2951).

- Snake_case the dotted arguments of the structural and conversion functions (#2932, #2950).

- Snake_case the dotted arguments of the community, HRG, motif and graphlet functions (#2932, #2948).

- Snake_case the dotted arguments of the layout functions (#2932, #2947).

- Snake_case the dotted arguments of the graph generators and degree-sequence functions (#2932, #2946).

- Rename iteration arguments to `n_iter`/`max_iter` (#2932, #2945).

- Rename `index` to `vertices`/`edges` in the attribute accessors (#2932, #2944).

- Rename edge-selector arguments to `edges` (#2932, #2943).

- Rename vertex-selector arguments to `vertices` and `vertex` (#2932, #2864).

- Purge legacy alias formals via the migration registry (#2932, #2863).

- Rename normalization flags to `normalized` (#2932, #2862).

- Snake_case weights arguments in clique functions and `cluster_infomap()` (#2932, #2861).

- Rename `nodes` to `n` in generators and `centr_*_tmax()` (#2932, #2860).

- Rename `algo` to `algorithm` in `page_rank()`, `feedback_arc_set()` and `feedback_vertex_set()` (#2932, #2859).

## Performance

- Read attributes without building a complete vertex or edge sequence (#2928).

- Index vertex sequences by a literal name or logical without building the data mask (#2927).

- Return a single-index result of `[.igraph.vs` without `c()` (#2940).

## Testing

### touchstone

- Benchmark name-free uses of vertex sequences on named graphs (#2939).

## Uncategorized

- Feat: accept two-column matrices/data frames in edge functions (#2700) (@schochastics, @41898282+github-actions\[bot\], #1827).


# igraph 2.99.99.9052

## Bug fixes

- Find the C releases for the manual links without a vendored changelog (#3048).

- Keep comments after the last test of a test-aaa file in place (#3047).

### series

- Accept a removal note between two tests of one name (#3046).

### series

- Splice vendored trees correctly on macOS (#3045).

### series

- Read r-universe verdicts from the API, now that package pages answer 403 (#3044).

- Print graphs in ASCII while Sweave runs (#3043).

- Legacy calls that mix positional and named tail arguments bind them as before (#3041).

- Calling igraph from a warning handler no longer corrupts the call that warned (#2983, #2999).

## Features

### series

- Port the forward cutover tooling from duckdb-r (#3042).

## Continuous integration

- Check Bioconductor reverse dependencies in revdep4 (#2994).

- Stop depending on forks in krlmlr's account (#3040).

- Run the per-commit checks in any fork that opts in, and move the series to schochastics/rigraph (#3039).

- Install dev packages from the universe-wide r-universe repositories (#3037).

- Use touchstone's latest version (#3031).

## Documentation

- Fix `topo_sort()` explanation (#3029, #3032).

## Testing

- Skip the `graph_from_graphdb()` download when the database is unreachable (#3038).

- Pin the results that the igraph C core 1.0 changes (#2997).


# igraph 2.99.99.9051

## Chore

- Declare every vignette builder in DESCRIPTION (#3025).


# igraph 2.99.99.9050

## Chore

- Tidy DESCRIPTION with `usethis::use_tidy_description()` (#3024).

## Continuous integration

- Sync workflows with cynkra/cynkratemplate (#3023).

- Run `each.yaml` on cynkratemplate's each-\* actions (#3022).


# igraph 2.99.99.9049

## Chore

- Auto-update from GitHub Actions (#3020).

## Documentation

- Stop vendoring igraph.r2cdocs, put it within R/ (#3007).


# igraph 2.99.99.9048

## Chore

- New Jarl lints ✨ (#3009).

## Continuous integration

- Try touchstone comment updating (#3016).

- Use new touchstone functionality (#3013).


# igraph 2.99.99.9047

## Continuous integration

- Gate the compiler warnings the glue answers for, in `rcc` and in `each` (#3004).


# igraph 2.99.99.9046

## Bug fixes

- Calling igraph from a warning handler no longer corrupts the call that warned (#2983, #2999).

- Keep rejecting directed graphs in `cluster_leiden()`, and pin its reported quality (#2996).

### series

- Show man/ in a series review.

  A review pull request hid `man/` with the rest of what is generated,
  but the maintainer wants it shown.
  A reviewer needs the rendered documentation changes,
  and `man/` is where roxygen writes them.

  Drop `man` from `series_review_hidden`.
  The review still hides the strand, `src/rinterface.c`, `src/cpp11.cpp`, `R/cpp11.R`,
  the `src/sources-glue-*.mk` files and `src/*.dd`.

  `series-land-test.sh` now asserts that a `man/` page is in the review,
  and its comparison with the series' green no longer lists `man/`.
  The series-land skill and the comment in `series-config.sh` say so.

  Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>
  Claude-Session: https://claude.ai/code/session_01JXnA76zWTu4ZD8BQCSYRpk

### series

- Finish an interrupted pick in series-vendor.sh (#2969).

- Keep `name` and `value` as the attributes of a vertex or edge sequence assignment (#2984).

- Validate permutations in `permute()` and `sample_correlated_gnp()` (#2982).

- Name `laplacian_matrix()` in its `normalized` deprecation message (#2980).

## Features

### series

- Let a series review stand on the `main` the series has ported (#3002).

### tools

- Categorize the impls igraph 1.0 adds, and stop on any without a category (#2998).

### series

- Audit vendored trees against upstream (#2960).

## Documentation

### series

- Brief the clean-context reviewer of a review pull request (#2973).

- Describe `tkplot()` and `console()` as defunct (#2981).

- Draft release notes since igraph 2.3.4 (#2978).

- Keep examples from loading igraphdata's namespace (#2976).

## Testing

- Split `test-aaa-auto.R` into one generated file per impl category, checked in CI (#3000).

- Pin the results that the igraph C core 1.0 changes (#2997).

- Add the vendoring series' tests that already pass on the current engine.

  The series' tests that call only functions `main` has, and pass against a build of `main`, land here first,
  so that the series carries only the tests that need the new engine.
  Two of the series' 19 new, changed or removed `test_that()` blocks qualify.

  - `test-assortativity.R`: 1 block, from the series' fix for weighted `igraph_assortativity[_nominal]()`.
  - `test-structural-properties.R`: 1 block, from the series' fix for weighted `igraph_density()`.

  Both check that the R functions ignore the `weight` edge attribute, as they do on the current engine.
  The new block in `test-community.R` calls `community_leiden_simple_impl()`, which `main` lacks.
  The changed and removed blocks in `test-aaa-auto.R` encode the new engine's behaviour.
  Both stay in the series.

  Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
  Claude-Session: https://claude.ai/code/session_01JXnA76zWTu4ZD8BQCSYRpk


# igraph 2.99.99.9045

## Breaking changes

- igraph now requires R 4.0.0 or later (#2876).

- Graphs, vertex sequences and edge sequences print in a new cli-styled format, with section rules, arrows for edges and typed attribute listings. Set `igraph_options(print.style = "classic")` to get the previous output with the `IGRAPH ... DNW-` header, for example in code or tests that parse it (#1959, #2682).

- `as_adjacency_matrix()`, `as_biadjacency_matrix()` and `power_centrality()` now use the `weight` edge attribute by default if the graph has one, like most other igraph functions. Pass `weights = NA` to get unweighted results. The two matrix functions take the new `weights` argument in place of `attr`, which is deprecated; `attr = NULL` still gives an unweighted matrix. `power_centrality()` previously ignored edge weights altogether (#903, #906, #1137, #2677, #2842).

- `tkplot()` and `console()` are defunct and throw an error. Use `plot()` or `rglplot()` to draw graphs (#2615).

- `layout_with_mds()` no longer accepts the `options` argument, which it ignored; passing it is an error (#2730, #2869).

- These functions and arguments, deprecated with a warning so far, are now defunct and throw an error (#1485, #2634):
  - `hub.score()` and `authority.score()`: use `hits_scores()`.
  - `bipartite.random.game()`: use `sample_bipartite_gnp()` or `sample_bipartite_gnm()`.
  - `layout.spring()`, `layout.svd()` and `layout.fruchterman.reingold.grid()`: use `layout_with_fr()`.
  - `bfs(father = )` and `dfs(father = )`: use `parent`.
  - `centr_degree_tmax()` without `loops`: pass `loops` explicitly.
  - `eigen_centrality(scale = FALSE)`: the scores are always scaled, so drop the argument.
  - `get_edge_ids()` with `vp` given as a matrix with two rows: pass a matrix with two columns.
  - `modularity_matrix(membership = )`: drop the argument, which was not used.
  - `sample_degseq()` with `method = "simple"`, `"simple.no.multiple"` or `"simple.no.multiple.uniform"`: use `"configuration"`, `"fast.heur.simple"` or `"configuration.simple"`.

## Lifecycle

- Optional arguments that adjust how a function works, such as `mode`, `weights` or `normalized`, are now keyword-only in about 230 functions: they come after `...` and must be named in full, for example `degree(g, mode = "in")`. Calls that pass them by position or by an abbreviated name keep working and signal a deprecation that shows the call to use instead. Defaults that depend on other arguments, such as `V(graph)`, are now written as `NULL` and resolved inside the function (#2758, #2759, #2760, #2761, #2762, #2763, #2764, #2765, #2766, #2767, #2768, #2769, #2770, #2771, #2772, #2773, #2774, #2775, #2776, #2777, #2778, #2784, #2812).

- The options `vertex.attr.comb` and `edge.attr.comb` are now `vertex_attr_combine` and `edge_attr_combine`, and the arguments of the same names in `simplify()`, `as_undirected()` and `contract()` follow suit. The dotted names keep working and signal a deprecation (#2742).

- All deprecated functions and arguments that warned only when called from the global environment or from tests now warn wherever they are called from, including from other packages, and the warning names the replacement (#1485, #2634). Besides the dotted names that snake_case functions replaced, such as `get.adjacency()` and `graph.data.frame()`, which the [handbook](https://github.com/igraph/rigraph/blob/main/handbook/usage/dotted-names/README.md) lists with their replacements, this affects `as_adj()`, `as_incidence_matrix()`, `as_phylo()`, `authority_score()`, `automorphisms()`, `bipartite()`, `blockGraphs()`, `bonpow()`, `clusters()`, `cutat()`, `dendPlot()`, `estimate_betweenness()`, `estimate_closeness()`, `estimate_edge_betweenness()`, `evcent()`, `exportPajek()`, `getIgraphOpt()`, `graph()`, `graph_()`, `graph_from_incidence_matrix()`, `hub_score()`, `maxcohesion()`, `maximal_ivs()`, `plotHierarchy()`, `sample_bipartite()`, `showtrace()`, `stCuts()` and `stMincuts()`, and these arguments:
  - `options = arpack_defaults`, the function rather than its result, in `arpack()`, `authority_score()`, `cluster_leading_eigen()`, `eigen_centrality()`, `hub_score()` and `spectrum()`.
  - `assortativity(types1 = , types2 = )`: use `values` and `values.in`.
  - `centr_eigen(scale = )`, `centr_eigen_tmax(scale = )` and `eigen_centrality(scale = TRUE)`.
  - `cluster_leiden(resolution_parameter = )`: use `resolution`.
  - `laplacian_matrix(normalized = )`: use `normalization`.
  - `make_lattice(circular = )`: use `periodic`.
  - An unnamed `mode` in `eccentricity()` and `radius()`, unnamed `values` and `values.in` in `assortativity()`, and unnamed `initial` and `fixed` in `cluster_label_prop()`.
  - A non-matrix `adjmatrix` in `graph_from_adjacency_matrix()`, or a non-symmetric one with `mode = "undirected"`.

- `get.edge()` and `layout.grid.3d()`, defunct since igraph 2.1.0, have been removed. Use `ends()` and `layout_on_grid()` (#2634).

## New features

- `union()`, `intersection()` and `compose()` gain `graph_attr_combine`, `vertex_attr_combine` and `edge_attr_combine` arguments, and `disjoint_union()` gains `graph_attr_combine`, to combine the attributes of the input graphs as `simplify()` and `contract()` do. The default, `"rename"`, keeps the previous behavior. The new `graph_attr_combine` option sets the default for graph attributes (#57, #2676, #2742).

- `V(g)$attr <- NULL` and `E(g)$attr <- NULL` remove the attribute, as `delete_vertex_attr()` and `delete_edge_attr()` do. Assigning `NULL` to a subset of vertices or edges, and other misuses of `V<-` and `E<-`, give informative errors (#1891, #2006).

- `graph_from_literal()` keeps the edge order of the formula when there are no loops or multiple edges to remove (#824, #1981, #2843).

## Bug fixes

- `bfs()` reports all requested root vertices in `root`, not only the first (#1639, #2693).

- `cut_at()` handles partial dendrograms from `cluster_leading_eigen()` (#58, #2599).

- `is_bipartite()` returns `FALSE` if the `type` vertex attribute contains `NA` or cannot be converted to logical, and functions for bipartite graphs explain which of the two applies (#710, #2598).

- `graph_from_adjacency_matrix()` no longer rejects a symmetric matrix as asymmetric because its row and column names differ (#2671, #2672).

- `graph_from_adjacency_matrix()` no longer runs out of memory for large sparse matrices with `mode = "lower"` or `mode = "upper"` (#2626, #2627).

- `is_chordal()` no longer leaks memory when `alpha` or `alpham1` is given (#2802).

- `as.dendrogram()` works for hierarchical random graphs, whose method was defined but not registered (#2641, #2692).

- Printing a graph as an adjacency list honors `getOption("max.print")` (#1462, #2680).

- Initialize the options pointer that `page_rank()` passes to the C core, which compilers flagged as possibly uninitialized (@MichaelChirico, #2751, #2792).

- The `cleanup` scripts remove the `src/Makevars` that `configure` generates, avoiding an `R CMD check` NOTE (#2746).

## Performance

- Functions that return lists of vertex sequences, such as `adjacent_vertices()`, `ego()`, `shortest_paths()` and `max_cliques()`, build them in a single pass in C (#2886, #2887, #2888).

- Speed up the modifiers of `make_()` and `sample_()`, such as `with_vertex_()` and `without_attr()` (#1468, #2600).

## Documentation

- Remove the outdated article on current deprecations from the website; the deprecation warnings name the replacements (#2848, #2873).

- Fix the documentation of `...` and other problems that roxygen2 warned about (#2641, #2868, #2870).

- Describe logical parameters consistently (#2487, #2707).

- Use "ID" and "IDs" consistently (#1683, #2694).

- State default values consistently in argument descriptions (#2716, #2737).

### Developer-facing docs

- Collect the contributor documentation in a handbook under `handbook/`, including the vendoring workflow for the C core (#2936).

- Document which arguments go before and after `...` in `CONTRIBUTING.md` (#2757), and the naming of `make_*()` and `sample_*()` functions (#801, #2738).

## Testing

- Cover the migrated signatures of the centrality, community, centralization and structural-properties functions, and optionally fail the suite on lifecycle deprecations that a test does not expect (#2782, #2785, #2786).

- Set local seeds without withr, stop leaking RNG state between tests, and use `expect_snapshot(error = TRUE)` instead of `expect_snapshot_error()` (#2670, #2713, #2714, #2721, #2736).

## Internal

- Generate the compatibility code for keyword-only arguments from per-topic registries under `tools/migrations/` (#2684, #2686, #2743, #2779, #2787).

- Benchmark performance-sensitive functions with touchstone on pull requests (#1338, #2685, #2688, #2689, #2882, #2914).

- Split the generated `R/aaa-auto.R` into per-category `R/aaa-<cat>.R` files, and separate top-level from helper functions in `src/rinterface_extra.c` (#2105, #2621, #2708).

- Vendor the C core reproducibly from upstream and the patches in `patch/`, one upstream commit at a time, and allow building the package under the name `igraph.dev` (#2934, #2935, #2938, #2949, #2956, #2957).

- Vendor the roxygen2 roclet from igraph.r2cdocs that links the documentation to the C library (#2899, #2955).

- Clean up the R code, largely with the Jarl linter: remove unused code, objects and variables, prefer idiomatic base R functions, and use descriptive names for temporary variables (#1328, #2653, #2654, #2655, #2656, #2657, #2658, #2659, #2660, #2661, #2662, #2663, #2664, #2665, #2666, #2667, #2668, #2669, #2678, #2723, #2724, #2725, #2726, #2727, #2728, #2729, #2731, #2732, #2733, #2734, #2735, #2739, #2740, #2781, #2874, #2881, #2918).

- Make `time_bins()` a regular function instead of a generic, and merge `R/epi.R` into `R/sir.R` (#2794, #2920).


# igraph 2.3.4

## Bug fixes

- Avoid deprecated special names in `structure()` calls and add `\usage` to the documentation of `%>%`, for compatibility with R-devel.

## Testing

- Skip the `layout_with_mds()` stress test with BLIS, where LAPACK's `DSYEVR` fails to converge for some random graphs.


# igraph 2.3.3

## Bug fixes

- Compatibility fix for withr update (#2705).


# igraph 2.3.2

## Bug fixes

- Fix obsolete Fortran syntax (#2644).


# igraph 2.3.1

## Bug fixes

- Fix mismatches between C function signatures and function calls. This only affects private functions that are defined but not yet used (#2620).


# igraph 2.3.0

## New features

- Add `make_wheel()` to expose `igraph_wheel()` (#1561, #2409).

- Add `transitive_closure()` function to compute the transitive closure of a graph (#1350, #2413).

- Add `make_full_multipartite()` and `make_turan()` graph constructors (#1562, #2406).

- Add `count_loops()` (#1379, #2414).

- Add `make_circulant()` to expose `igraph_circulant()` (#1563, #2407).

- Add `mean_degree()` (#1380, #2415).

- Add `count_reachable()` function (#1349, #2412).

- Add `invalidate_cache()` (#1387, #2416).

- `graphlet_basis()` returns a list of vertices in the `"cliques"` component instead of a raw integer matrix (#2470, #2472).

- `vertices()` now errors on duplicate attribute names (#1248, #2430).

- Implement generic mechanism for `layout_()` modifiers, allowing layout algorithms to be composed and adjusted uniformly (#1473, #2435).

- Change graph constructors to use explicit named arguments instead of positional ones (#2466, #2467).

- Improve formatting of error messages originating from the C library (#2202, #2515).

- Functions that accept a single vertex now check that exactly one vertex is passed (#2556).

## Bug fixes

- Error call in `with_vertex_()`/`with_edge_()` should report the public `make_()` function, not the internal helper (#2609).

- Not all loops are plotted when a graph has multiple loops at the same vertex (#2594, #2595).

- Fix `hrg_game_impl()` which produced incorrect results (#2577, #2578).

- `graphlet_proj()` no longer erroneously assigns class `"igraphHRG"` to the returned graph.

- Support character labels in `assortativity_nominal()` in addition to integer type codes (#1283, #2432).

- Fix uninitialized variable warnings when building with R 4.5 on Windows (#2526, #2527).

- `modularity()` now uses the `"weights"` edge attribute automatically when no `weights` argument is supplied.

- Fix `alpha_centrality()` crash when `weights` is set to a custom edge attribute name rather than a numeric vector (#915, #2403).

- Fix matrix lists for output when returning multiple matrices from C.

## Documentation

- Error messages throughout the package now use the `cli` package for consistent, styled output instead of base R `stop()` (#731, #2588).

- The R Consortium is listed as a funder with its ROR ID in the package metadata (#2587).

- Fixes to the pkgdown reference index (#2590, #2592).

- Documentation pages for R functions now automatically link to the corresponding C library documentation (#2518).

## Testing

- Structured unit tests alongside snapshot tests have been added for all autogenerated `_impl` functions in `test-aaa-auto.R`, verifying argument passing and return values (#2448, #2449).

## Internal

- The R interface for most C library functions is now autogenerated using the py-stimulus framework, covering 108+ functions including BFS and DFS callbacks, leading-eigenvector community detection, motif callbacks, sparse matrix operations, and graph-list constructors. Arguments use snake_case naming throughout for consistency (#2152, #2424, #2442, #2461, #2462, #2464, #2465, #2484, #2485, #2531, #2532, #2533, #2534, #2540, #2550, #2551, #2552, #2553, #2554, #2555).

- Most direct `.Call()` invocations to C library functions have been replaced with autogenerated `_impl()` wrapper functions that use explicit named arguments, covering all R source files (`R/assortativity.R`, `R/bipartite.R`, `R/centrality.R`, `R/centralization.R`, `R/cliques.R`, `R/coloring.R`, `R/embedding.R`, `R/flow.R`, `R/games.R`, `R/layout.R`, `R/make.R`, `R/other.R`, `R/simple.R`, `R/structural-properties.R`, `R/topology.R`, `R/trees.R`, `R/triangles.R`, and others) (#2332, #2334, #2345, #2347, #2348, #2351, #2352, #2355, #2357, #2358, #2359, #2361, #2362, #2363, #2364, #2365, #2366, #2367, #2368, #2369, #2370, #2372, #2373, #2374, #2379, #2380, #2382, #2383, #2384, #2386, #2388, #2398, #2422, #2423, #2428, #2429, #2434, #2443, #2471, #2476, #2477, #2478, #2539, #2541, #2545, #2546).


# igraph 2.2.3

## Chore

- Remove calls to non-API functions.


# igraph 2.2.2

## Chore

- Remove calls to unused APIs only used in the conversion of very old graph objects.


# igraph 2.2.1

## Chore

- Fix ASAN checks.

- Add protection to fix rchk error.

## Testing

- Improve centralitystress test (#2214).

- Fix flaky test.


# igraph 2.2.0

Update C core to version 0.10.17. See <https://github.com/igraph/rigraph/blob/20552ef94aed6ae4b23465ae8c7e4d3b0e558c71/src/vendor/cigraph/CHANGELOG.md> for a complete changelog, in particular the section "Breaking changes".

## Features

- Generate almost all R implementations (#2047).

- Expose `align_layout()` and add to `layout_nicely()` to align layout with axis automatically (#1907, #1957, #1958).

- Expose `simple_cycles()` which lists all simple cycles (#1573, #1580).

- Expose `is_complete()`, `is_clique()` and `is_ivs()` (#1316, #1388, #1581).

- Expose `find_cycle()` (#1471, #1571).

- Expose `feedback_vertex_set()` to find a minimum feedback vertex set in a graph (#1446, #1447, #1560).

- Add `weights` parameter to `local_scan()` (#1082, #1448, #1982).

- Add more layouts to `tkplot()` (#160, #1967).

- Add `plot(mark.lwd = )` to change line width of mark.groups (#306, #1898).

- Add `plot(vertex.label.angle = , vertex.label.adj = )` arguments to rotate vertex labels (#106, #1899).

- Add relative size scaling to vertices in `plot()` (@gvegayon, #172).

- Split `sample_bipartite()` into two functions for the G(n, m) and G(n, p) case (#630, #1692).

- Implement multi attribute assignment (#55, #1916) and adding attributes via data frames (#1373, #1669, #1716). Support factors in `graph_from_data_frame()` (#34, #1829).

- All `_hrg()` functions check their argument (#1074, #1699).

- HRG printing with `type = "auto"` uses `"plain"` for large trees (#1879).

- `get_edge_ids()` accepts data frames and matrices (#1663).

- `igraph_version()` returns version of C core in an attribute (#1208, #1781).

## Breaking changes

- Breaking change: change arguments default and order for `graph_from_lcf()` (#1858, #1872).

- Breaking change: Subset assignment of a graph avoids addition of double edges and ignores loops unless the new `loops` argument is set to `TRUE` (#1662, #1661).

- Breaking change: remove deprecated `neimode` parameter from `bfs()` and `dfs()` (#1105, #1526).

- Breaking change: stricter deprecation of non-functional parameters of `layout_with_kk()` and `layout_with_fr()` (#1108, #1628).

## Bug fixes

- `NA` attribute values are replaced with default values in `plot()` (#293, #1707).

- `NA` checking only in from/to columns of edge data frame (#1906).

- Keep vertex attribute type for `disjoint_union()` (#1640, #1909).

- Error in bipartite projection if `type` is not a vertex attribute (#898, #1889).

- Do not try to destroy non-initialized SIR objects upon error (#1888).

- Added proper `NA` handling for matrix inputs (#917, #918, #1828).

- Remove string matrix support from functions operating on biadjacency matrices (#1540, #1542, #1803).

- Integer vectors are validated before transferring them to the C library (#1434, #1582).

- Changed base location for `graph_from_graphdb()` and added tests (#1712, #1732).

- Recycling of logical vectors when indexing into edge/vertex selectors now throws an error (#848, #1731).

- Use `function()` instead of `(x)` in `arrow.mode` (#1722).

- Temporarily disable generating an interface for `igraph_simple_cycles_callback()` as the framework for handling callback functions is not yet present.

## Plotting bug fixes

- Adjust loop position to vertex size in `plot()` (#1980).

- Don't rescale plot coordinates to `[-1,1] x [-1,1]` by default (#1492, #1956, #1962).

- Fail if `"layout"` attribute doesn't match the number of vertices (#1880).

- Automatically arrange loops in `plot()` (#407, #556, #1881).

- Vectorized drawing of arrows in `plot()` (#257, #1904).

- Allow more than one edge label font family in `plot()` (#37, #1896).

- Pie shapes now work as intended (#1882, #1883).

- Loops not plotted on canvas (#1799, #1800).

- Replace `NA` values in `label` attributes in `plot()` with default values (#1796, #1797).

- Removed duplicated plotting of arrow heads (#640, #1709).

- Correct mapping of edge label properties in plots when loops are present (#157, #1706).

## Documentation

- Welcome Maëlle Salmon and David Schoch as authors (#1733), add author links (#1821).

- Remove demos (#2008).

- Add 2023 preprint (#1240, #1984).

- Update allcontributors info (#1975).

- Link to replacements of deprecated functions (#1823).

- Add documentation of all file formats to `read_graph()` and `write_graph()` (#777, #1969). Recommend `saveRDS()` and `readRDS()` for saving and loading graphs (#1242, #1700).

- Document return value of `make_clusters()` (#1794).

- Clarify that `girth()` returns `Inf` for acyclic graphs (@eqmooring, #1831).

- Clarify the use of weights in `layout_with_kk()`.

- Refer to current latest version of R in troubleshooting page.

- Fix typos in `laplacian_matrix()` documentation.

- Document ellipsis in `cohesion()` (#971, #1985).

- Correct the description of the `weights` parameter of `hits_scores()`.

- Better describe output of `all_shortest_paths()` (#1029, #1778).

- `make_graph()` now supports `"Groetzsch"` as an alias of `"Grotzsch"`. This change was implemented in the C core.

- Update description of `order` parameter of `ego()` and related functions (#1746).

- Added lifecycle table (#1525).

- Add more about igraph.r2cdocs in the contributing guide (#1686, #1697).

## Performance

- Accelerate check if an index sequence corresponds to the entire list of vertices (#1427, #1818).

- Faster single bracket querying of a graph (#1465, #1658).


# igraph 2.1.4

## Testing

- Tweak tests that use the graph package.


# igraph 2.1.3

## Features

- Use `_pv` destroy functions to satisfy ASAN checks (#1630).

- Use safe accessor to vector elements (#1633).

## Chore

- Replace `graph.isomorphic()` with `isomorphic()` (#1583, #1623).

## Documentation

- Convert `plot.common.Rd` to roxygen2 (#1424, #1636).

- Remove broken example from `graph_from_graphdb()` manual page (#1622, #1637).

- Document argument for NCOL format in `read_graph()` (#1621).

- Make documentation of `disjoint_union()` consistent with behavior (#1587, #1641).

- Add central note about experimental functions (#1624).


# igraph 2.1.2

## Bug fixes

- `adjacent_vertices()` and `incident_edges()` are now correct if the `"return.vs.es"` option is `FALSE` (@stibu81, #1605, #1606).

- Fix protection errors reported by rchk (#1592).

- Fix the incorrect handling of the `sample` parameter in `sample_motifs()` and ensure that the default `sample.size` is integer (#1568).

## Documentation

- Clarify what type of graph each community detection function supports.

- Improve `?read_graph` and `?write_graph` documentation.

- Improve `all_simple_paths()` documentation.

- `cluster_optimal()` does support directed graphs.

## Testing

- Test handling of `"return.vs.es"` in several functions (@stibu81, #1610).


# igraph 2.1.1

See <https://github.com/igraph/rigraph/blob/9828d7b11be330f994f07ae93a071b356eced903/src/vendor/cigraph/CHANGELOG.md> for a complete changelog, in particular the section "Breaking changes".

## Features

- Add `p.value` and `p.precision` arguments to `fit_power_law()` to control the computation of the p-value (#1546).

## Bug fixes

- Preserve `as.undirected()` signature thanks to @jhollway, regression introduced in igraph 2.1.0 (#1536).

## Lifecycle

- Deprecate `eigen_centrality(scale = )` (#1543).
- Put deprecation message at the beginning not the end of the similarity functions (#1549).

## Documentation

- Update allcontributors table (#1552).
- Use mathjax for now (#1538).

## Internal

- Prepare for libxml2 depending on bcrypt, use pkg-config (#1556, @kalibera).


# igraph 2.1.0

See <https://github.com/igraph/rigraph/blob/05973441b83decdeab8cc9c500a642c00b924770/src/vendor/cigraph/CHANGELOG.md> for a complete changelog, in particular the section "Breaking changes".

## Lifecycle

### Breaking changes

- Breaking change: remove tkigraph from {igraph} proper (#1474).
- Breaking change: Hard-deprecate `get.edge()` and `layout.grid.3d()` which have been deprecated for 10 years (#1398).
- Breaking change: use `rlang::arg_match()` in `igraph.match.arg()` (#1165).

### In-progress deprecations

We are working towards a more consistent interface, especially as regards function naming: ultimately we want the igraph functions to use snake case.
Please update your scripts and codebases as soon as you can.

- Add `independence_number()` as an alias of `ivs_size()` (#1522).
- Add `get_edge_ids()` as an alias of `get.edge.ids()` (#1510).
- Increase the deprecation signal to a warning for `hub.score()` and `authority.score()` both replaced by `hits_scores()` (#1352).
- Soft-deprecate `erdos.renyi.game()` and `random.graph.game()` (#1509).

## Features

### C library

- Update vendored C/igraph sources to igraph/igraph@d2e0f4eb567dfc505227c346a015bef574c4ccd1.

### New functionality

- Support `fit_power_law(implementation = "plfit.p")` to compute the P-value (#1386).
- Add `max_degree()` (#1403).
- Add experimental `sample_chung_lu()` (#1416).
- Rename methods available for `sample_degseq()` and add the `"edge.switching.simple"` method (#1376).
- Weight support for `eccentricity()` and `radius()` (#1211).
- Add some argument checking to `add_shape()` (#1478).

### More informative errors

- Export `.from()` etc. with behavior similar to `dplyr::across()` (#1436): functions like `.from()` are meant to be used inside `[` but now if an user misuses them, the error is more informative.

## Bug fixes

- Fix including diagonal elements in dense adjacency matrices (#1437).
- Align the body of `graph.lattice()` with its replacement `make_lattice()` (#1439).
- Use `deprecated()` as default value for `circular` argument to `make_lattice()` (#1431).
- `subgraph_centrality()` now ignores edge directions (#1414).
- Remove unintended type conversions when using `disjoint_union()` (#1375).
- Add missing `PROTECT()` (#1382).
- Fix reading of LGL and NCOL files (broken in 2.0.0) (#1347).
- Fixed potential memory leak in `R_igraph_community_to_membership2()` (#1367).

## Documentation

- Improve the manual page of `sample_()` (#1477).
- Improve cross-links from `make_()` manual page (#1476).
- Update `is_separator()` documentation based on C docs (#1467).
- Add DOI to citation (#1450).
- Improve documentation of normalization methods for laplacian_matrix() (#1420).
- Fix typos in `?plot.common` (@gvegayon) (#1413).
- Fix `sample_degseq()` example (#1297).
- Fix `graph_from_adjacency_matrix()` examples to avoid warnings (#1302).
- Replace `\dontrun{}` with `@examplesIf` (#1307).
- Improve `sample_gnp()` examples.
- Improve centralization docs.
- Further clarifications for `betweenness()` (#1489).
- Clarify how betweenness with cutoff is normalized.
- Fix `centr_eigen_tmax()` docs.
- Make `edge_density()` examples relevant.
- Improve `eigen_centrality()` documentation.
- Improved `cluster_edge_betweenness()` documentation.
- `sample_forestfire()` tests and example (#1318).

### Developer-facing docs

- Add slightly tweaked boilerplate `CONTRIBUTING.md` (#1423).
- Update troubleshooting document.
- Use {devtag} for internal function docs (#1507).
- Make `.igraph.progress()` and `.igraph.status()` more internal (#1516).


# igraph 2.0.3

See <https://github.com/igraph/rigraph/blob/3299d31/src/vendor/cigraph/CHANGELOG.md> for a complete changelog of the bundled C core, and <https://github.com/igraph/rigraph/compare/f3fa58b..3299d31#diff-aeb78e0159780a9b26daabaf6f95f450b0cfec7161fc735f27ad69145a57dc84> for the changes since the igraph 2.0.1.
(A permanent link to the most recent changelog of the C core used in the R package is
<https://github.com/igraph/rigraph/blob/main/src/vendor/cigraph/CHANGELOG.md>.)

## Features

- GMP is no longer a dependency (#1256), libxml2 (#1282) and glpk are optional.
- Update vendored sources to igraph/igraph@857a125069c226f266562b3781b82833fe1d59d9.
- New `voronoi_cells()` to compute the Voronoi partitioning of a graph (#1173).

## Bug fixes

- Fix `rglplot(edge_label = )` (#1267).

## Continuous integration

- Run examples with sanitizer (#1288).
- Add scheduled builds.

## Documentation

- Make `x11()` usage in example happen only in interactive sessions (#1301).
- Remove misleading comment about warning given as no warning is given (#1294).
- Improve `min_st_separators()` documentation (#1264).
- Add link to discussion forum (#1279) and logo (#1280).
- Add code finding duplicate `@seealso`, and use it (#1270).
- Remove duplicate `@seealso` from `?sample_pa` (#1268).
- Remove incorrect claim about handling of complete graphs by `is_separator()` and `is_min_separator()` (#1263).
- Fix error messages mentioning to mention `upgrade_graph()` instead of the nonexisting `upgrade_version()` (#1252).
- Split `is_bipartite()` manual page from other manual page (#1230).
- Improve bug report template.
- `CITATION.cff` contains only the first three version components.
- Install lock workflow to lock stale discussions after one year (#1304).

## Internal

- Replace use of deprecated `barabasi.game()` with `sample_pa()` (#1291).
- Auto-generate `are_adjacent()`, avoid deprecated `igraph_are_connected()` C function (#1254).


# igraph 2.0.2

See <https://github.com/igraph/rigraph/blob/f3fa58b/src/vendor/cigraph/CHANGELOG.md> for a complete changelog of the bundled C core, and <https://github.com/igraph/rigraph/compare/1bd2bf79..f3fa58b#diff-aeb78e0159780a9b26daabaf6f95f450b0cfec7161fc735f27ad69145a57dc84> for the changes since the igraph 2.0.1.
(A permanent link to the most recent changelog of the C core used in the R package is
<https://github.com/igraph/rigraph/blob/main/src/vendor/cigraph/CHANGELOG.md>.)

## Bug fixes

- `g + vertices(1, 2, foo = 3)` works again, regression introduced in igraph 2.0.0 (#1247).
- `sample_pa()` respects the `out.seq` and `out.dist` arguments again, regression introduced in igraph 2.0.0 (#1226).
- `isomorphisms()` and `subgraph_isomorphisims(method = "vf2")` work again, regression introduced in 2.0.0 (#1219).
- `biconnected_components()` now returns edge and vertex sequences again, regression introduced in 2.0.0 (#1213).
- Remove zeros from the `order` and `order.out` components returned by `dfs()`, regression introduced in 2.0.0 (#1179).
- Memory leaks when converting data to C (#1196).

## Features

- `realize_bipartite_degseq()` creates a bipartite graph from two degree sequences (#1212).
- `is_biconnected()` checks if a graph is biconnected (#1204).
- `distances()` now supports the Floyd-Warshall algorithm (#1186).

## Documentation

- Use more culturally diverse names in intro vignettes (#1246).
- Formatting tweaks in introductory vignettes (#1243).
- Recommend {pak} instead of {remotes} (#1228).
- Fix typo in `mean_distance()` docs.
- Update troubleshooting document, emphasize issues with Anaconda environments (#1209).
- Improved docs for shortest path functions (#1201).
- Document `"dsatur"` heuristic for `greedy_vertex_coloring()` (#1206).
- Remove scg related docs (#1167).
- Fix typo in `?articulation_points` (#1191).
- Improve installation and troubleshooting instructions (#1184).
- Improve docs of assortativity (#1151).

## Testing

- Add tests for `isomorphisms()` and `subgraph_isomorphisms()` (#1225).

## Packaging

- Always use bundled mini-gmp (#1233).
- `config.h` defines `HAVE___UINT128_T` (#1216).
- Do not rely on `which` program during configuration (#1232).
- `configure` manage libxml multiple include paths (#1197).
- Remove empty string in `configure` (#1235).
- Link Fortran runtime on Windows as needed by arpack. (#1215).
- Workaround for deprecated enum values not being supported with old GCC (#1205).
- `HAVE_GFORTRAN` flag for `win` and `ucrt` (#1171).
- `make_empty_graph()` is now fully auto-generated (#1068).
- Eliminate manual edits from autogenerated files (#1207).
- Add read-only comments for RStudio IDE (#1152).

## Internal

- Remove unused patch files (#1234).
- Update stimulus to 0.21.4 (#1210).
- Avoid duplicate objects (#1223).
- Eliminate a compiler warning from simpleraytracer (#1185).


# igraph 2.0.1.1

## Bug fixes

- Avoid `is.R()` which is deprecated in R 4.4.0.


# igraph 2.0.1

## Bug fixes

- Use cpp11 for simpleraytracer glue to avoid `-Wlto` warnings (#1163).


# igraph 2.0.0

This major release brings development in line with the C core at <https://github.com/igraph/igraph>.
See <https://github.com/igraph/rigraph/blob/1bd2bf79/src/vendor/cigraph/CHANGELOG.md> for a complete changelog, in particular the section "Breaking changes".
(A permanent link to the most recent changelog of the C core used in the R package is
<https://github.com/igraph/rigraph/blob/main/src/vendor/cigraph/CHANGELOG.md>.)

Version 1.6.0 of the R package used version 0.9.9 of the C core.
The changes in the 0.10 series of the C core are relevant for version 2.0.0 of the R package, but not all C core functions are exposed in the R interface.
Changes to the implementation of some functions in the C core may be reflected in functions in the R package.

The change log below is a summary of the additional changes in the R interface.

## Breaking changes

- `get.edge.ids(multi = TRUE)` and `as_adjacency_matrix(edges = )` are no longer supported (#1101, #1080).

- Remove `NA` padding for `dfs(unreachable = FALSE)$order` and `$order.out` and for `bfs(unreachable = FALSE)$order`, also for `igraph_options(return.vs.es = FALSE)` (#1062, #1124).

- `laplacian_matrix(normalized = TRUE)` uses a different normalization method (#1102).

- `fit_power_law()` no longer returns a `KS.p` component.

- Remove default value for `loops` argument of `centr_degree_tmax()` (#1114).

- `as_adjacency_matrix()` no longer supports attributes of type `character` (#1072).

- Remove `graph.isomorphic.34()` (#1065, #1067).

- Use `lifecycle::deprecate_soft()` for most deprecated functions (#1024, #1025, #1104).

- The system libraries GLPK, GMP, and libxml2 are now mandatory for compiling from source.


## Bug fixes

- Add scalar conversion checks in a few critical places (#1069).

- Check that we receive a scalar when expecting a scalar in C code (#1051).

- Check that matrix sizes are in the supported range before passing them to R (#1066).

- `transitivity()` now produces a named vector in the local (weighted) case (#1057).

- `plot()` correctly computes intersections between edges and rectangle vertices (#1021).

- Fix compilation on Windows with spaces in the Rtools path (#1000).

## Features

- Use 30 bits of R's RNG (#1079).

- Breaking change: Remove `NA` padding for `dfs(unreachable = FALSE)$order` and `$order.out` and for `bfs(unreachable = FALSE)$order`, also for `igraph_options(return.vs.es = FALSE)` (#1062, #1124).

- New `k_shortest_paths()` to compute the first k shortest paths between two vertices (#1028).

## Documentation

- Add GitHub bug report form.

- New `vignette("deprecated-dot-case")` that lists deprecated functions and their alternatives (#1013).

- Move deprecation badge to top of doc pages.

- Remove usage of `get.adjacency()` from intro vignettes (#1084).

- Fix math formatting in `fit_power_law()` docs.

- Fix incorrect usage in `subgraph.edges()` example.

- Clarify that Infomap considers edge directions.

- Improve edge connectivity docs (#1119).

- Add some missing diacritics.

## Internal

- Use `[]` assignment for converting matrices (#1035).

- Move towards autogenerating all bindings (#1043).

- Use %\|\|% from rlang (#1112).

- Replace loop by `lapply()` when returning vertex and edge sets (#1033).

- Do not duplicate prototypes, use a common header for `rinterface.c` and `rinterface_extra.c` (#1055).

- Clean up some auto-generation code (#1031), remove unused parts from code generation (#1032), eliminate the use of some deprecated C functions.

- Use integers for mode enum in `cluster_label_prop()`.

- Standardize the handling of some stimulus enum types (#1064).

- Remove unused vectorlist / matrixlist destructors (#1070).

- Remove unused stimulus type VERTEXSETLIST_INT (#1049).

- Remove unused types (#1060).

- Fix Stimulus definitions (#997).

- Avoid deprecated `R_igraph_automorphisms()` (#999).

- Use new ARPACK_DEFAULTS symbol from C core for default arpack options.

- Ignore upstream CITATION file to avoid R CMD check NOTE (#1007).

- Add Aviator configuration.

## Testing

- Add `as_biadjacency_matrix()` tests for named vectors (#1154, #1155).

- Test transferring colors in isomorphism functions (#1050).


# igraph 1.6.0

## Breaking changes

- New `arpack_defaults()` replaces `igraph.arpack.default` and `arpack_defaults` lists (#800), with consistent usage checks (#966).

- Define methods for `ape::as.phylo()` instead of own `as_phylo()` generic, remove deprecated `asPhylo()` (#763).

- `bfs()` with unreachable nodes returns zero instead of `NaN` as `rank` (#956), and negative instead of `NaN` for `dist` (#926).

- `random_walk()` adds one more step, the resulting list of vertices is of length `steps + 1` (#934).

- `girth()` returns `Inf` for acyclic graphs (#931).

- Remove some behaviour / parameters that were deprecated in 1.3 (#842).

- Remove `scg_eps()`, `scg_group()` and `scg_semi_proj()`, broken and no longer maintained (#946).

## Bug fixes

- Fix `printf()` warning (#975).

- Fix calls to `isSymmetric()` for matrix objects with a class (#965).

- Reduce frequency of interruption checks (#957).

## Features

- Change "incidence matrix" naming to "biadjacency matrix" (#962).

- Add aliases using the neighborhood terminology for all ego functions: (#950).

- Rename arguments to `assortativity(values, values.in)` from `types1` and `types2` (#952).

- Add ellipsis to `cluster_label_prop()` (#954).

- Placeholders for `is_acyclic()` and `is_forest()`, to be implemented in igraph 2.0.0 (#945).

- `is_tree(details = TRUE)` designates the first vertex as root for non-trees (#935).

- `all_shortest_paths()` returns the vertex list in both `res` and `vpaths` components (#930).

- Improve symmetry check for adjacency matrices on input (#911).

- Warn if non-symmetric undirected adjacency matrix (#904).

## Documentation

- Remove duplicate `\seealso{}` (#948).

- Update `knnk()` and `sir()` docs.

- Fix formula in `reciprocity()` docs.

- `strength()` does not give a warning when no weights are given.

- Update `sample_smallworld()` manual page (#895).

- Correct documentation for weighted cliques.

- Update Erdos-Renyi model docs.

## Testing

- Clean up tests (#967).

- Stabilize tests for `cluster_label_prop()` (#932), `sample_pa()` (#927), `cluster_louvain()` (#933), SIR (#936), `sample_forestfire()` (#929).

- Hard-code graph used in test (#928).

- Update GML test file (#925).

- Improve test for sampling from Dirichlet distribution (#923).

- Omit test that no longer holds with igraph 0.10 (#922).

- Stabilize test in preparation for upgrade (#920).

- Stabilize plot test (#919).

- Fix checks.


# igraph 1.5.1

## Breaking changes

- Breaking change: start deprecation of `estimate_betweenness()`, `estimate_edge_betweenness()`, `estimate_closeness()` (#852).

## Bug fixes

- `identical_graphs()` now correctly detects identical graphs without node or edge attributes (#757).

## Internal

- Change ownership rules of attribute objects (#870).

- `R_SEXP_to_igraph()` and `R_SEXP_to_igraph_copy()` get `igraph_t` object from external pointer (#865).

- Remove `ETIME()` call from Fortran code, already in CRAN version 1.5.0.1 (#858).

- Ensure that `_GNU_SOURCE` is always defined (#877).

- Fix `make clean` (#860).

- Fix generation of code for functions with `VERTEX_COLOR` out-arguments (#850).

- Use `-lquadmath` in `Makevars.win`, for compatibility with alternative R distributions such as Microsoft R Open (#855).

- `getRversion()` uses strings.

## Documentation

- Add cffr file and a GHA workflow that updates it automatically (#873).

- Undeprecate `neighborhood()` (#851).

- Remove redundant reference to AUTHORS from DESCRIPTION.

## Refactoring

- Breaking change: start deprecation of `estimate_betweenness()`, `estimate_edge_betweenness()`, `estimate_closeness()` (#852).


# igraph 1.5.0

## Breaking changes

The internal format of graph objects has changed in a mostly backward-compatible way, to prepare for upgrading the C core to 0.10. Details are described at <https://github.com/igraph/rigraph/wiki/The-igraph-object-format>. Accessing graph objects that have been created with an older igraph version give a clean error message with instructions (#832). The new format cannot be read by igraph 1.4.3 or older, the following error is raised when trying to do so:

```
This graph was created by an old(er) igraph version.
  Call upgrade_graph() on it to use with the current igraph version
  For now we convert it on the fly...
Error in is_directed(object) :
  REAL() can only be applied to a 'numeric', not a 'NULL'
```

The only supported remedy is to upgrade the igraph package to version 1.5.0 or later.

`graph_version()` now returns an integer scalar (#832, #847), `4` as of igraph 1.5.0 (#835).

## Features

- Vertex and edge sequences are converted to numeric vectors when used in attributes (#808).

- New `largest_component()` returns the largest connected component (#786, @ngmaclaren).

## Bug fixes

- Fix error message in `make_graph()` when `simplify = ...` is used with a non-formula (#834).

## Testing

- Add more tests for `graph_from_literal()` (#826).

- Reenable serialization test and tests for `dyad_census()`, stabilize tests (#809, #822, #823).

## Documentation

- The documentation for the R package is now hosted at <https://r.igraph.org/> (#780).

- Update `vignette("installation-troubleshooting")`.

- Fix use of deprecated functions in examples, e.g., replace `gsize()` by `ecount()` (#827).

- Fix typos in `?eigen_centrality` docs (@JJ).

- Update CONTRIBUTING.md and ORCID information (#791, #774).

- Add DOI to CITATION (#773).

## Internal

- Add data for old igraph versions as constructed objects, and tests (#838).

- Ensure we're always using named indexes to access the internal data structure (#784).

- Prepare migration to igraph/C 0.10 (#781).

- Update generated interface (#765).


# igraph 1.4.3

## Internal

- Fix tests for dev waldo (#779, @hadley).

- Fix linking on Windows: gfortran needs quadmath. (#778).

## Documentation

- Mention limitation of Pajek reader (#776).


# igraph 1.4.2

## Breaking changes

- Remove `igraph.eigen.default()` and `eigen_defaults`, introduce internal `eigen_defaults()` as a function (#741).

- Remove broken `nexus*()` functions (#705), and `srand()` (#701).


## C core

- Update C core.

- ARPACK-based calculations are now interruptible.

- `shortest_paths()` and `all_shortest_paths()` no longer crash when an invalid `from` vertex is passed and weights are being used.

See [diff](https://github.com/igraph/igraph/compare/87c70998344a39b44218f7af903bf62b8bbf3e71...98304787bc811bf709be5aeddea7b570c370988e) for details.


## Printing

- Use true vertex names for printing vertex sets. If a vertex set captures a relationship between vertices (e.g., the `father` component of `bfs()`), the vertex set is printed as a named vector (#754).

- Suggest restarting R session after fatal error (#745).


## Bug fixes

- `as_long_data_frame()` now correctly processes vertex attributes and works with graphs without vertex attributes (#748).

- `as.hclust(hrg.fit(g))` works again (#721).


## Documentation

- The documentation is now available at <https://igraph.org/> (#743).

- Reorganize function reference (#662).

- Replace `graph()` with `make_graph()` in examples (#738).

- Add docs for `as.hclust.igraphHRG()` (#733).

- Merged man page of `hub_score()` and `authority_score()` (#698).

- Refactor contributors listing (#647).

- Improve "family" titles (#679).

- Improve docs of ego/neighborhood functions.

- Improve `transitivity()` docs.


## Internal

- Introduce cpp11 package to improve error handling in the long run (#720).

- Avoid longjmp for error handling and interrupts (#751).

- `as.hclust.igraphHRG` uses `.Call()` interface (#727).


# igraph 1.4.1

## Bug fixes

- `console()` now works again and provides a Tcl/Tk based UI where igraph can post status messages and progress info (#664).

- Fix errors when printing long vertex names (#677, @ahmohamed).

- Fix regression that broke builds on some systems (e.g., GCC version 5 or earlier), introduced in igraph 1.4.0 (#670, #671).

- `fit_hrg()` does not crash any more when called with a graph that has less than three vertices.

## Documentation

- Various improvements (#663, @maelle; #667).

## Internal

- Fix warning about `yyget_leng()` returning wrong type when using LTO (#676).

- Don't mention C++11 or C++17 for best compatibility with both newest R and older compilers, while still requesting a C++ compiler for linking.

- Don't ignore `build/` when building the package because the vignette index is built there.

- Skip plot test entirely on R-devel.

- Avoid submodules for building igraph (#674).

- Makevars cleanup (#671).

- Add Zenodo configuration file.


# igraph 1.4.0

## Breaking changes

 - Breaking change: Allow change of attribute type when setting attribute for all vertices or edges; only attributes of length 1 or the length of the target set allowed (#633).


## Added

 - `tkplot()` gained a `palette` argument and it is now using the same palette as `plot()` by default, for sake of consistency.
 - `plot.igraph()` gained a `loop.size` argument that can be used to scale the common radius of the loop edges.

## Fixed

 - The default maximum number of iterations for ARPACK has been increased to 3000 to match that of the igraph C core.
 - Rare convergence problems have been corrected in `cluster_leading_eigen()`.
 - All ARPACK-based functions now respect random seeds set in R when generating a random starting vector.
 - `igraph_version()` returned an invalid value in 1.3.4, this is now corrected.
 - The value of `par(xpd=...)` is now restored after plotting a graph.
 - Fixed a bug in `as.dendrogram.communities()` for large dendrograms, thanks
   to @pkharchenko (see PR #292).
 - Fixed two bugs in `graph_from_incidence_matrix()` that prevented the creation of directed graphs with `mode="all"` from dense or sparse matrices.
 - `dfs()` accidentally returned zero-based root vertex indices in the result object; this is now fixed and the indices are now 1-based.
 - `as_graphnel()` does not duplicate loop edges any more.
 - `as_graphnel()` now checks that the input graph has no multi-edges. Multi-edges are not supported by the graphNEL class.
 - `convex_hull()` now returns the vertices of the convex hull with 1-based indexing.
 - Some `rgl.*()` function calls in the codebase were replaced with equivalent `*3d()` function calls in preparation for upcoming deprecations in `rgl` (see PR #619)
 - `plot.igraph()` does not use the `frame=...` partial argument any more when calling `plot.default()`. The default `NULL` value of `frame.plot` is now also handled correctly.
 - `hub_score()` and `authority_score()` considered self-loops only once on the diagonal of the adjacency matrix of undirected graphs, thus the result was not identical to that obtained by `eigen_centrality()` on loopy undirected graphs. This is now corrected.
 - `distances()` no longer ignores the `mode` parameter when `algorithm='johnson'`.

## Deprecated

 - `automorphisms()` was renamed to `count_automorphisms()`; the old name is still available, but it is deprecated.

## Other

 - Documentation improvements.
 - The Github repository was now moved to a single-branch setup where the package can be built from the `main` branch directly.
 - Added igraph extended tutorial as an R vignette (#587).
 - igraph now has a homepage based on `pkgdown` thanks to @maelle (see #645). This will eventually become the official homepage.

# igraph 1.3.5

Added:

- `mark.groups=...` argument of `plot.igraph()` now accepts `communities`
  objects

Fixed:

- Negative degree exponents are not allowed any more in `sample_pa()` and
  `sample_aging_pa()`.

- Package updated to be compatible with Matrix 1.5.

Other:

 - Documentation improvements and fixes.

# igraph 1.3.4

Added:

- `sample_asym_pref()` now returns the generated types of the vertices in the
  vertex attributes named `outtype` and `intype`.

Fixed:

- `layout_nicely()` does not recurse infinitely any more if it is assigned to
  the `layout` attribute of a graph

- `layout_nicely()` now ignores edge weights when there are non-positive
  edge weights. This is needed because igraph 1.3.3 started validating edge
  weights in `layout_with_fr()` and `layout_with_drl()`, resulting in
  errors when `layout_nicely()` was used on weighted graphs with negative
  weights. Since `layout_nicely()` is the default layout algorithm for
  `plot()`, most users were not even aware that they were using the FR or
  DrL layouts behind the scenes. Now the policy is that `layout_nicely()`
  attempts to get the job done without errors if possible, even if that means
  that edge weights must be ignored. A warning is printed if this is the case.

# igraph 1.3.3

Added:

- `reverse_edges()` reverses specific or all edges in a graph.

- Single-bracket indexing of `V()` and `E()` resolves attribute names in the
  indexing expressions by default (for instance, `E(g)[weight > x]` matches
  edges with a weight larger than a threshold). This can be problematic if the
  attribute masks one of the variables in the local evaluation context.
  We now have a pronoun called `.env` (similarly to `rlang::.env`) that
  allows you to force attribute name lookup to the calling environment. For
  sake of completeness, we also provide `.data` (similarly to `rlang::.data`)
  to force attribute name lookup to the vertex / edge attributes only. These
  pronouns are automatically injected into the environment where the indexing
  expression is evaluated.

Deprecated:

- Names of functions that can be used inside a `V()` or `E()` indexing start
  with a dot since igraph 1.1.1; however, the old dotless names did not print
  a deprecation warning so this may have gone unnoticed for years. We are
  introducting a deprecation warning for `nei()`, `innei()`, `outnei()`,
  `inc()`, `from()` and `to()` inside single-bracket indexing of vertex and
  edge sequences and will remove the old variants soon.

# igraph 1.3.2

The C core is updated to 0.9.9, fixing a range of bugs.

Fixed:

- The length of size-zero `communities` objects is now reported correctly.
- `layout_with_kk()` would fail to produce reasonable results with the default initial
  coordinates. This has been corrected, however, this function no longer produces
  precisely the same output for a given graph as before. To restore the previous
  behaviour, use `layout_with_kk(g, coord=layout_in_circle(g))` in 2D or
  `layout_with_kk(g, dim=3, coord=layout_on_sphere(g))` in 3D.
- Indexing an `igraph.vs` object with `v[x, na_ok=T]` now correctly handles the
  `na_ok` argument in all cases; previous versions ignored it when `x` was
  a single number.

Other:

 - Documentation improvements and fixes.

# igraph 1.3.1

Fixed:

- `graph_from_adjacency_matrix()` now works with sparse matrices even if the
  cell values in the sparse matrix are unspecified.
- Fixed crash in `cluster_walktrap()` when `modularity=FALSE` and `membership=FALSE`.
- `cluster_walktrap()` no longer accepts invalid weight vectors.
- `cluster_walktrap()` no longer returns a modularity vector of invalid length for
  disconnected graphs. This also fixes some rare failures of this function on
  weighted disconnected graphs.
- `edge_attr()` does not ignore its `index=...` argument any more.
- `automorphisms()`, `automorphism_group()` and `canonical_permutation()` now
  allow all possible values supported by the C core in the `sh` argument.
  Earlier versions supported only `"fm"`.
- The `vertex.frame.width` plotting parameter now allows zero and negative
  values; these will simply remove the outline of the corresponding vertex.
- The documentation of the `sh` argument of the BLISS isomorphism algorithm in
  `isomorphic()` was fixed; earlier versions incorrectly referred to `sh1` and
  `sh2`.
- `dominator_tree()` now conforms to its documentation with respect to the
  `dom` component of the result: it contains the indices of the dominator
  vertices for each vertex and `-1` for the root of the dominator tree.
- Mentions of the `"power"` algorithm of `page_rank()` have been removed from
  the documentation, as this method is no longer available.
- Several other documentation fixes to bring the docs up to date with new behaviours
  in igraph 1.3.

# igraph 1.3.0

The C core is updated to 0.9.7, fixing a range of bugs and introducing a number
of new functions.

Added:

- `has_eulerian_path()` and `has_eulerian_cycle()` decides whether there is an
  Eulerian path or cycle in the graph.
- `eulerian_path()` and `eulerian_cycle()` returns the edges and vertices in an
  Eulerian path or cycle in the graph.
- `any_loop()` checks whether a graph contains at least one loop edge.
- `is_tree()` checks whether a graph is a tree and also finds a possible root
- `to_prufer()` converts a tree graph into its Prufer sequence
- `make_from_prufer()` creates a tree graph from its Prufer sequence
- `sample_tree()` to sample labelled trees uniformly at random
- `sample_spanning_tree()` to sample spanning trees of an undirected graph
  uniformly at random
- `automorphisms()` and `canonical_permutation()` now supports vertex colors
- `random_edge_walk()` to record the edges traversed during a random walk
- `harmonic_centrality()` calculates the harmonic centrality of vertices,
  optionally with a cutoff on path lengths
- `mean_distance()` now supports edge weights and it can also return the number
  of unconnected vertex pairs when `details=TRUE` is passed as an argument
- `greedy_vertex_coloring()` finds vertex colorings based on a simple greedy
  algorithm.
- `bridges()` finds the bridges (cut-edges) of a graph
- The frame width of circle, rectangle and square vertex shapes can now be
  adjusted on plots with the `frame.width` vertex attribute or the
  `vertex.frame.width` keyword argument, thanks to @simoncarrignon .
  See PR #500 for more details.
- `automorphism_group()` returns a possible (not necessarily minimal)
  generating set of the automorphism group of a graph.
- `global_efficiency()` calculates the global efficiency of the graph.
- `local_efficiency()` calculates the local efficiency of each vertex in a graph.
- `average_local_efficiency()` calculates the average local efficiency across
  the set of vertices in a graph.
- `rewire(each_edge(...))` now supports rewiring only one endpoint of each edge.
- `realize_degseq()` generates graphs from degree sequences in a deterministic
  manner. It is also available as `make_(degseq(..., deterministic=TRUE))`.
- `clique_size_counts()` counts cliques of different sizes without storing them all.
- `feedback_arc_set()` finds a minimum-weight feedback arc set in a graph, either
  with an exact integer programming algorithm or with a linear-time approximation.
- `make_bipartite_graph()` now handles vertices with names.
- `shortest_paths()` now supports graphs with negative edge weights.
- `min_cut()` now supports s-t mincuts even if `value.only=FALSE`.
- `as.matrix()` now supports converting an igraph graph to an adjacency or edge
  list matrix representation. See `as.matrix.igraph()` for more details. This
  function was migrated from `intergraph`; thanks to Michal Bojanowski.

Fixed:

- `is_connected()` now returns FALSE for the null graph
- Calling `length()` on a graph now returns the number of vertices to make it
  consistent with indexing the graph with `[[`.
- `diameter()` now corrently returns infinity for disconnected graphs when
  `unconnected=FALSE`. Previous versions returned the number of vertices plus
  one, which was clearly invalid for weighted graphs.
- `mean_distance()` now correctly treats the path length between disconnected
  vertices as infinite when `unconnected=FALSE`. Previous versions used the
  number of vertices plus one, adding a bias towards this number, even if the
  graph was weighted and the number of vertices plus one was not a path length
  that could safely have been considered as being longer than any "valid" path.
- `layout_with_sugiyama()` now handles the case of exactly one extra virtual
  node correctly; fixes #85
- `bfs()` and `dfs()` callback functions now correctly receive 1-based vertex
  indices and ranks; it used to be zero-based in earlier versions
- Accidentally returning a non-logical value from a `bfs()` or `dfs()` callback
  does not crash R any more
- Calling `print()` on a graph with a small `max.lines` value (smaller than the
  number of lines needed to print the attribute list and the header) does not
  raise an error any more; fixes #179
- `as_adjacency_matrix(edges=TRUE, sparse=TRUE)` now consistently returns the
  last edge ID for each cell in the matrix instead of summing them.
- Using the `+` and `-` operators with a `path()` object consisting of two
  vertices is now handled correctly; fixes #355
- `topo_sort()` now throws an error if the input graph is not acyclic instead
  of returning an incorrect partial ordering.
- Weighted transitivity calculations (i.e. `transitivity(mode="barrat")` now
  throw an error for multigraphs; the implementation does not work correctly
  for multigraphs and earlier versions did not warn about this.

Changed:

- The `neimode` argument of `bfs()` and `dfs()` was renamed to `mode` for sake
  of consistency with other functions. The old argument name is deprecated and
  will be removed in 1.4.0.
- `bfs()` and `dfs()` callback functions now correctly receive 1-based vertex
  indices and ranks; it used to be zero-based in earlier versions. (This is
  actually a bugfix so it's also mentioned in the "Fixed" section).
- `closeness()`, `betweenness()` and `edge_betweenness()` now all take a
  `cutoff` argument on their own. `estimate_closeness()`, `estimate_betweenness()`
  and `estimate_edge_betweenness()` became aliases, with identical signature.
  They are _not_ deprecated but their implementation might change in future
  versions to provide proper estimation schemes instead of a simple cutoff-based
  approximation. If you explicitly need cutoffs and you want your results to be
  reproducible with future versions, use `closeness()`, `betweenness()` and
  `edge_betweenness()` in your code with a `cutoff` argument.
- `closeness()` now only considers _reachable_ vertices during the calculation;
  in other words, closeness centrality is now calculated on a per-component
  basis for disconnected graphs. Earlier versions considered _all_ vertices.

Deprecated:

- Using `cutoff=0` for `closeness()`, `betweenness()` and `edge_betweenness()`
  is deprecated; if you want exact scores, use a negative cutoff. `cutoff=0`
  will be interpreted literally from igraph 1.4.0.
- `centr_degree_tmax()` now prints a warning when it is invoked without an
  explicit `loops` argument. `loops` will be mandatory from igraph 1.4.0.
- The `nexus_list()`, `nexus_info()`, `nexus_get()` and `nexus_search()`
  functions now return an error informing the user that the Nexus graph
  repository has been taken offline (actually, several years ago). These
  functions will be removed in 1.4.0.
- The `edges` argument of `as_adjacency_matrix()` is deprecated; it will be
  removed in igraph 1.4.0.

Removed:

- The deprecated `page_rank_old()` function and the deprecated `power` method of
  `page_rank()` were removed.

# igraph 1.2.11

Dec 27, 2021

No user visible changes.

# igraph 1.2.10

Dec 14, 2021

Fixed:

- The macOS versions of `igraph` were accidentally built without GraphML
  support on CRAN; this should now be fixed.

# igraph 1.2.9

Nov 22, 2021

No user visible changes.

# igraph 1.2.8

Oct 26, 2021

No user visible changes.

# igraph 1.2.7

Oct 15, 2021

The C core is updated to 0.8.5, fixing a range of bugs and introducing a number of new functions.

Added:

- cluster_leiden added (#399).
- cluster_fluid_communities added (#454)

Fixed:

- `make_lattice()` correctly rounds `length` to the nearest integer while
  printing a warning (#115).
- `make_empty_graph(NULL)` now prints an error instead of producing an
  invalid graph (#404).
- `make_graph(c())` now produces an empty graph instead of printing a
  misleading error message (#431).
- Printing a graph where some edges have NA as the names of both endpoints
  does not produce a misleading error message any more (#410).
- The `types` argument of functions related to bipartite graphs now prints
  a warning when the types are coerced to booleans (#476).
- Betweenness normalisation no longer overflows (#442).
- `layout_with_sugiyama()` returns a layout of type matrix even if there is
  only one vertex in the graph (#408).
- Plotting a null graph (i.e. a graph with no vertices) does not throw an error
  any more (#387).

Deprecated:

- The `membership` argument of `modularity.matrix()` is now deprecated as the
  function never needed it anyway.
- `modularity()` now prints a warning when it is applied on a directed graph
  because the implementation in igraph's C core does not support directed
  graphs as of version 0.8.5. The warning will be turned into an error in
  the next minor (1.3.0) version of the R interface; the error will be removed
  later when the C core is updated to a version that supports modularity for
  directed networks.
- `transitivity()` now prints a warning when its local variant (`type="local"`)
  is called on a directed graph or a graph with multiple edges beecause the
  implementation in the C core of igraph does not work reliably in these cases
  as of version 0.8.5. The warning will be turned into an error in the next
  minor (1.3.0) version of the R interface; the error will be removed later
  when the C core is updated to a version that supports transitivity for
  networks with multiple edges.

Misc:

- Documentation improvements.

# igraph 1.2.6

Oct 5, 2020

No user visible changes.

# igraph 1.2.5

Mar 27, 2020

No user visible changes.

# igraph 1.2.4

Feb 13, 2019

No user visible changes.

# igraph 1.2.3

Jan 27, 2019

No user visible changes.

# igraph 1.2.2

Jul  27, 2018

No user visible changes.

# igraph 1.2.1

- The GLPK library is optional, if it is not available, then the
  `cluster_optimal()` function does not work. Unfortunately we cannot
  bundle the GLPK library into igraph on CRAN any more, because CRAN
  maintainers forbid the pragmas in its source code.
- Removed the NMF package dependency, and related functions.
- Fix compilation without libxml2

# igraph 1.1.2

Jul 20, 2017

- Fix compilation on Solaris


# igraph 1.1.1

Jul 13, 2017

- Graph id is printed in the header, and a `graph_id` function was added
- Fix `edge_attr` for some index values
- Fix a `bfs()` bug, `restricted` argument was zero-based
- `match_vertices` is exported now
- `%>%` is re-exported in a better way, to avoid interference with other
  packages
- `ego_` functions default to `order = 1` now
- New function `igraph_with_opt` to run code with temporary igraph
  options settings
- Fix broken `sample_asym_pref` function
- Fix `curve_multiple` to avoid warnings for graphs with self-loops.
- The `NMF` package is only suggested now, it is not a hard
  dependency
- Fix gen_uid.c _SVID_SOURCE issues
- Avoid drawing straight lines as Bezier curves
- Use the `pkgconfig` package for options. This allows setting options
  on a per-package basis. E.g. a package using igraph can set `return.vs.es`
  to `FALSE` in its `.onLoad()` function, and then igraph will return
  plain numeric vectors instead of vertex/edge sequences
  *if called from this package*.
- `igraph_options()` returns the *old* values of the updated options,
  this is actually useful, returning the new values was not.
- `with_igraph_opt()` function to temporarily change values of
  igraph options.
- `get.edge()` is deprecated, use `ends()` instead. (This was already the case
  for igraph 1.0.0, but we forgot to add a NEWS point for it.)
- Do not redefine `.Call()`, to make native calls faster.
- Speed up special cases of indexing vertex sequences.
- Removed an `anyNA()` call, to be compatible with older R versions.
- Fixed a fast-greedy community finding bug,
  https://github.com/igraph/igraph/issues/836
- Fixed `head_of()` and `tail_of()`, they were mixed up.
- Plot: make `label.dist` independent of label lengths, fixes #63.
- Plot: no error for unknown graphical parameters.
- Import functions from base packages, to eliminate
  `R CMD check` `NOTE`s.
- Re-add support for edge weights in Fruchterman-Reingold layout
- Check membership vector in `modularity()`.
- Rename `str.igraph()` to `print_all()`.
- Use the igraph version in exported graphs, instead of @VERSION@ #75.
- Functions that can be used inside a `V()` or `E()` indexing
  now begin with a dot. Old names are deprecated.
  New names: `.nei()`, `.innei()`, `.outnei()`, `.inc()`, `.from()`,
  `.to()`. #22
- Fix packages that convert graphs to graph::graphNEL: they
  don't need to attach 'graph' manually any more.
- Fix a bugs in `layout_with_dh`, `layout_with_gem` and
  `layout_with_sugiyama`. They crashed in some cases.

# igraph 1.0.1

June 26, 2015

Some minor updates:

- Documentation fixes.
- Do not require a C++-11 compiler any more.
- Fedora, Solaris and Windows compilation fixes.

# igraph 1.0.0

June 21, 2015

## Release notes

This is a new major version of igraph, and then why not call
it 1.0.0. This does not mean that it is ready, it'll never be
ready.

The biggest changes in the release are
- the new function names. Most functions were renamed to
  make them more consistent and readable. (Relax, old names
  can still be used, no need to update any code.)
- Better operations for vertex and edge sequences. Most functions
  return proper vertex/edge sequences instead of numeric ids.
- The versatile `make_()` and `make_graph()` functions to
  create graphs.

## Major changes

- Many functions were renamed. Old names are not documented,
  but can still be used.
- A generic `make_graph()` function to create graphs.
- A generic `layout_()` (not the underscore!) function
  to create graph layouts, see also `add_layout_()`.
- The igraph data type has changed. You need to call
  `upgrade_graph()` on graphs created with previous igraph
  versions.
- Vertex and edge sequence operations: union, intersection, etc.
- Vertex and edge sequences can only be used with the graphs they
  belong to. This is now strictly checked.
- Most functions that return a (sub)set of vertices
  or edges return vertex or edge sequences instead.
- Vertex and edge sequences have a `[[` operator now,
  for easy viewing of vertex/edge metadata.
- Vertex and edge sequences are implemented as weak references.
  See also the `as_ids()` function to convert them to simple ids.
- Vertex order can be specified for the circle layout now.
- Davidson-Harel layout algorithm `layout_with_dh()`.
- GEM layout algorithm `layout_with_gem()`.
- Neighborhood functions have a `mindist` parameter for the
  smallest distance to consider.
- `all_simple_paths()` function to list all simple paths in a graph.
- `triangles()` lists all triangles in a graph.
- Fruchterman-Reingold and Kamada-Kawai layout algorithms
  rewritten from scratch. They are much faster and follow the
  original publications closely.
- Nicer printing of graphs, vertex and edge sequences.
- `local_scan()` function calculates scan statistics.
- Embeddings: `embed_adjacency_matrix()` and `embed_laplacian_matrix()`.
- Product operator: `*`, the same graph multiple times. Can be also
  used as `rep()`.
- Better default colors, color palettes for vertices.
- Random walk on a graph: `random_walk()`
- `adjacent_vertices()` and `incident_edges()` functions,
  they are vectorized, as opposed to `neighhors()` and `incident()`.
- Convert a graph to a _long_ data frame with `as_long_data_frame()`.

## Bug fixes

Too many to list. Please try if your issue was fixed and (re-)report
it if not. Thanks!

# igraph 0.7.1

April 21, 2014

## Release Notes

Some bug fixes, to make sure that the code included in
'Statistical Analysis of Network Data with R' works. See
https://github.com/kolaczyk/sand

## Detailed changes:

- Graph drawing: fix labels of curved edges, issue #181.
- Graph drawing: allow fixing edge labels at given positions,
  issue #181.
- Drop the 'type' vertex attribute after bipartite projection,
  the projections are not bipartite any more, issue #255.
- Print logical attributes in header properly (i.e. encoded by `l`,
  not `x`,  which is for complex attributes. Issue #578.
- Add a constructor for `communities` objects, see `create.communities()`.
  Issue #547.
- Better error handling in the GraphML parser.
- GraphML reader is a bit more lenient now; makes it possible to read
  GraphML files saved from yWorks apps.
- Fixed a bug in `constaint()`, issue #580.
- Bipartite projection now detects invalid edges instead of giving
  a cryptic error, issue #543.
- Fixed the `simplify` argument of `graph.formula()`, which was
  broken, issue #586.
- The function `crossing()` adds better names to the result,
  fixes issue #587.
- The `sir()` function gives an error if the input graph is
  not simple, fixes issue #582.
- Calling igraph functions from igraph callbacks is not allowed now,
  fixes issue #571.

# igraph 0.7.0

February 4, 2014

## Release Notes

There are a bunch of new features in the library itself, and
other important changes in the life of the project. Thanks everyone
for sending code and reporting bugs!

### igraph @ github

igraph's development has moved from Launchpad to github.
This has actually happened several month ago, but never
announced officially. The place for reporting bugs is
at https://github.com/igraph/igraph/issues.

### New homepage

igraph's homepage is now hosted at http://igraph.org, and it is
brand new. We wanted to make it easier to use and modern.

### Better nightly downloads

You can download nightly builds from igraph at
http://igraph.org/nightly. Source and binary R packages (for windows
and OSX), are all built.

## New features and bug fixes

- Added a demo for hierarchical random graphs, invoke it via
  `demo(hrg)`.
- Make attribute prefixes optional when writing a GraphML file.
- Added function `mod.matrix()`.
- Support edge weights in leading eigenvector community detection.
- Added the LAD library for checking (sub)graph isomorphism, version 1.
- Logical attributes.
- Added `layout.bipartite()` function, a simple two-column layout
  for bipartite graphs.
- Support incidence matrices in bipartite Pajek files.
- Pajek files in matrix format are now directed by default, unless they
  are bipartite.
- Support weighted (and signed) networks in Pajek when file is in
  matrix format.
- Fixed a bug in `barabasi.game()`, algorithm psumtree-multiple
  just froze.
- Function `layout.mds()` by default returns a layout matrix now.
- Added support for Boolean attributes in the GraphML and GML readers
  and writer.
- Change MDS layout coordinates, first dim is according to first
  eigenvalue, etc.
- `plot.communities()` (`plot.igraph()`, really) draws a border
  around the marked groups by default.
- printing graphs now converts the `name` graph attribute to character
- Convenience functions to query and set all attributes at once:
  `vertex.attriubutes()`, `graph.attributes()` and `edge.attributes()`.
- Function `graph.disjoint.union()` handles attributes now.
- Rewrite `graph.union()` to handle attributes properly.
- `rewire()`: now supports the generation and destruction of loops.
- Erdos-Renyi type bipartite random graphs: `bipartite.random.game()`.
- Support the new options (predecessors and inbound_edges) of
  `get_shortest_paths()`, reorganized the output of
  `get.shortest.paths()` completely.
- Added `graphlets()` and related functions.
- Fix modularity values of multilevel community if there are no merges
  at all.
- Fixed bug when deleting edges with FALSE in the matrix notation.
- Fix `bonpow()` and `alpha.centrality()` and make sure that the
  sparse solver is called.
- `tkplot()` news: enable setting coordinates from the command line
  via `tkplot.setcoords()` and access to the canvas via
  `tkplot.canvas()`.
- Fixed a potential crash in `igraph_edge_connectivity()`, because of an
  un-initialized variable in the C code.
- Avoiding overflow in `closeness()` and related functions.
- Check for NAs after converting 'type' to logical in
  `bipartite.projection()`.
- `graphNEL` conversion functions only load the 'graph' package if it was
  not loaded before and they load it at the end of the search path,
  to minimize conflicts.
- Fixed a bug when creating graphs from adjacency matrices, we now convert
  them to double, in case they are integers.
- Fixed an invalid memory read (and a potential crash) in the infomap
  community detection.
- Fixed a memory leak in the functions with attribute combinations.
- Removed some memory leaks from the SCG functions.
- Fixed some memory leaks in the ray tracer.
- Fixed memory leak in `graph.bfs()` and `graph.dfs()`.
- Fix a bug in triad census that set the first element of the result
  to NaN.
- Fixed a crash in `is.chordal()`.
- Fixed a bug in weighted modularity calculation, sum of the weights
  was truncated to an integer.
- Fixed a bug in weighted multilevel communtiies, the maximum weight
  was rounded to an integer.
- Fixed a bug in `centralization.closeness.tmax()`.
- Reimplement push-relabel maximum flow with gap heuristics.
- Maximum flow functions now return some statistics about the push
  relabel algorithm steps.
- Function `arpack()` now gives error message if unknown options are
  given.
- Fixed missing whitespace in Pajek writer when the ID attribute was
  numeric.
- Fixed a bug that caused the GML reader to crash when the ID
  attribute was non-numeric.
- Fixed issue #500, potential segfault if the two graphs in BLISS
  differ in the number of vertices or edges.
- Added `igraphtest()` function.
- Fix dyad census instability, sometimes incorrect results were
  reported.
- Dyad census detects integer overflow now and gives a warning.
- Function `add.edges()` does not allow now zeros in the vertex set.
- Added a function to count the number of adjacent triangles:
  `adjacent.triangles()`.
- Added `graph.eigen()` function, eigenproblems on adjacency matrices.
- Added some workarounds for functions that create a lot of
  graphs, `decompose.graph()` and `graph.neighborhood()` use it.
  Fixes issue #508.
- Added weights support for `optimal.community()`, closes #511.
- Faster maximal clique finding.
- Added a function to count maximum cliques.
- Set operations: union, intersection, disjoint, union, difference,
  compose now work based on vertex names (if they are present) and
  keep attributes, closes #20.
- Removed functions `graph.intersection.by.name()`,
  `graph.union.by.name()`, `graph.difference.by.name()`.
- The `+` operator on graphs now calls `graph.union()` if both
  argument graphs are named, and calls `graph.disjoint.union()`
  otherwise.
- Added function `igraph.version()`.
- Generate graphs from a stochastic block model: `sbm.game()`.
- Do not suggest the stats, XML, jpeg and png packages any more.
- Fixed a `set.vertex/edge.attribute` bug that changed both
  graph objects, after copying (#533)
- Fixed a bug in `barabasi.game` that caused crashes.
- We use PRPACK to calculate PageRank scores
  see https://github.com/dgleich/prpack
- Added`'which` argument to `bipartite.projection` (#307).
- Add `normalized` argument to closeness functions, fixes issue #3.
- R: better handling of complex attributes, `[[` on vertex/edge sets,
  fixes #231.
- Implement the `start` argument in `hrg.fit` (#225).
- Set root vertex in Reingold-Tilford layout, solves #473.
- Fix betweenness normalization for directed graphs.
- Fixed a bug in `graph.density` that resulted in incorrect values for
  undirected graphs with loops
- Fixed a bug when many graphs were created in one C call
  (e.g. by `graph.decompose`), causing #550.
- Fixed sparse `graph.adjacency` bugs for graphs with one edge,
  and graphs with zero edges.
- Fixed a bug that made Bellman-Ford shortest paths calculations fail.
- Fixed a `graph.adjacency` bug for undirected, weighted graphs and
  sparse matrices.
- `main`, `sub`, `xlab` and `ylab` are proper graphics parameters
  now (#555).
- `graph.data.frame` coerces arguments to data frame (#557).
- Fixed a minimum cut bug for weighted undirected graphs (#564).
- Functions for simulating epidemics (SIR model) on networks,
  see the `sir` function.
- Fixed argument ordering in `graph.mincut` and related functions.
- Avoid copying attributes in query functions and print (#573),
  these functions are much faster now for graphs with many
  vertices/edges and attributes.
- Speed up writing GML and GraphML files, if some attributes are
  integer. It was really-really slow.
- Fix multiple root vertices in `graph.bfs` (#575).

# igraph 0.6.6

Released Oct 28, 2013

Some bugs fixed:

- Fixed a potential crash in the infomap.community() function.
- Various fixed for the operators that work on vertex names (#136).
- Fixed an example in the arpack() manual page.
- arpack() now gives error message if unknown options
  are supplied (#492).
- Better arpack() error messages.
- Fixed missing whitespace in Pajek writer when ID attribute
  was numeric.
- Fixed dyad census instability, sometimes incorrect
  results were reported (#496).
- Fixed a bug that caused the GML reader to crash when the ID
  attribute was non-numeric
- Fixed a potential segfault if the two graphs in BLISS
  differ in the number of vertices or edges (#500).
- Added the igraphtest() function to run tests from R (#485).
- Dyad census detects integer overflow now and gives a warning (#497).
- R: add.edges() does not allow now zeros in the vertex set (#503).
- Add C++ namespace to the files that didn't have one.
  Fixes some incompatibility with other packages (e.g. rgl)
  and mysterious crashes (#523).
- Fixed a bug that caused a side effect in set.vertex.attributes(),
  set.edge.attributes() and set.graph.attributes() (#533).
- Fixed a bug in degree.distribution() and cluster.distribution()
  (#257).

# igraph 0.6.5-2

Released May 16, 2013

Worked two CRAN check problems, and a gfortran bug (string bound
checking does not work if code is called from C and without string
length arguments at the "right" place).

Otherwise identical to 0.6.5-1.

# igraph 0.6.5-1

Released February 27, 2013

Fixing an annoying bug, that broke two other packages on CRAN:

- Setting graph attributes failed sometimes, if the attributes were
  lists or other complex objects.

# igraph 0.6.5

Released February 24, 2013

This is a minor release, to fix some very annoying bugs in 0.6.4:

- igraph should now work well with older R versions.
- Eliminate gap between vertex and edge when plotting an edge without an arrow.
  Fixes #1118448.
- Fixed an out-of-bounds array indexing error in the DrL layout, that
  potentially caused crashes.
- Fixed a crash in weighted betweenness calculation.
- Plotting: fixed a bug that caused misplaced arrows at rectangle
  vertex shapes.

# igraph 0.6.4

Released February 2, 2013

The version number is not a mistake, we jump to 0.6.4 from 0.6,
for technical reasons. This version was actually never really
released, but some R packages of this version were uploaded to
CRAN, so we include this version in this NEW file.

## New features and bug fixes

- Added a vertex shape API for defining new vertex shapes, and also
  a couple of new vertex shapes.
- Added the get.data.frame() function, opposite of graph.data.frame().
- Added bipartite support to the Pajek reader and writer, closes bug
  #1042298.
- degree.sequence.game() has a new method now: "simple_no_multiple".
- Added the is.degree.sequence() and is.graphical.degree.sequence()
  functions.
- rewire() has a new method: "loops", that can create loop edges.
- Walktrap community detection now handles isolates.
- layout.mds() returns a layout matrix now.
- layout.mds() uses LAPACK instead of ARPACK.
- Handle the '~' character in write.graph and read.graph. Bug
  #1066986.
- Added k.regular.game().
- Use vertex names to plot if no labels are specified in the function
  call or as vertex attributes. Fixes issue #1085431.
- power.law.fit() can now use a C implementation.

- Fixed a bug in barabasi.game() when out.seq was an empty vector.
- Fixed a bug that made functions with a progress bar fail if called
  from another package.
- Fixed a bug when creating graphs from a weighted integer adjacency
  matrix via graph.adjacency(). Bug #1019624.
- Fixed overflow issues in centralization calculations.
- Fixed a minimal.st.separators() bug, some vertex sets were incorrectly
  reported as separators. Bug #1033045.
- Fixed a bug that mishandled vertex colors in VF2 isomorphism
  functions. Bug #1032819.
- Pajek exporter now always quotes strings, thanks to Elena Tea Russo.
- Fixed a bug with handling small edge weights in shortest paths
  calculation in shortest.paths() (Dijkstra's algorithm.) Thanks to
  Martin J Reed.
- Weighted transitivity uses V(graph) as 'vids' if it is NULL.
- Fixed a bug when 'pie' vertices were drawn together with other
  vertex shapes.
- Speed up printing graphs.
- Speed up attribute queries and other basic operations, by avoiding
  copying of the graph. Bug #1043616.
- Fixed a bug in the NCV setting for ARPACK functions. It cannot be
  bigger than the matrix size.
- layout.merge()'s DLA mode has better defaults now.
- Fixed a bug in layout.mds() that resulted vertices on top of each
  other.
- Fixed a bug in layout.spring(), it was not working properly.
- Fixed layout.svd(), which was completely defunct.
- Fixed a bug in layout.graphopt() that caused warnings and on
  some platforms crashes.
- Fixed community.to.membership(). Bug #1022850.
- Fixed a graph.incidence() crash if it was called with a non-matrix
  argument.
- Fixed a get.shortest.paths bug, when output was set to "both".
- Motif finding functions return NA for isomorphism classes that are
  not motifs (i.e. not connected). Fixes bug #1050859.
- Fixed get.adjacency() when attr is given, and the attribute has some
  complex type. Bug #1025799.
- Fixed attribute name in graph.adjacency() for dense matrices. Bug
  #1066952.
- Fixed erratic behavior of alpha.centrality().
- Fixed igraph indexing, when attr is given. Bug #1073705.
- Fixed a bug when calculating the largest cliques of a directed
  graph. Bug #1073800.
- Fixed a bug in the maximal clique search, closes #1074402.
- Warn for negative weights when calculating PageRank.
- Fixed dense, unweighted graph.adjacency when diag=FALSE. Closes
  issue #1077425.
- Fixed a bug in eccentricity() and radius(), the results were often
  simply wrong.
- Fixed a bug in get.all.shortest.paths() when some edges had zero weight.
- graph.data.frame() is more careful when vertex names are numbers, to
  avoid their scientific notation. Fixes issue #1082221.
- Better check for NAs in vertex names. Fixes issue #1087215
- Fixed a potential crash in the DrL layout generator.
- Fixed a bug in the Reingold-Tilford layout when the graph is
  directed and mode != ALL.

# igraph 0.6

Released June 11, 2012

See also the release notes at
http://igraph.sf.net/relnotes-0.6.html

## R: Major new features

- Vertices and edges are numbered from 1 instead of 0.
  Note that this makes most of the old R igraph code incompatible
  with igraph 0.6. If you want to use your old code, please use
  the igraph0 package. See more at http://igraph.sf.net/relnotes-0.6.html.
- The '[' and '[[' operators can now be used on igraph graphs,
  for '[' the graph behaves as an adjacency matrix, for '[[' is
  is treated as an adjacency list. It is also much simpler to
  manipulate the graph structure, i.e. add/remove edges and vertices,
  with some new operators. See more at ?graph.structure.
- In all functions that take a vector or list of vertices or edges,
  vertex/edge names can be given instead of the numeric ids.
- New package 'igraphdata', contains a number of data sets that can
  be used directly in igraph.
- Igraph now supports loading graphs from the Nexus online data
  repository, see nexus.get(), nexus.info(), nexus.list() and
  nexus.search().
- All the community structure finding algorithm return a 'communities'
  object now, which has a bunch of useful operations, see
  ?communities for details.
- Vertex and edge attributes are handled much better now. They
  are kept whenever possible, and can be combined via a flexible API.
  See ?attribute.combination.
- R now prints igraph graphs to the screen in a more structured and
  informative way. The output of summary() was also updated
  accordingly.

## R: Other new features

- It is possible to mark vertex groups on plots, via
  shading. Communities and cohesive blocks are plotted using this by
  default.
- Some igraph demos are now available, see a list via
  'demo(package="igraph")'.
- igraph now tries to select the optimal layout algorithm, when
  plotting a graph.
- Added a simple console, using Tcl/Tk. It contains a text area
  for status messages and also a status bar. See igraph.console().
- Reimplemented igraph options support, see igraph.options() and
  getIgraphOpt().
- Igraph functions can now print status messages.

## R: New or updated functions

### Community detection

- The multi-level modularity optimization community structure detection
  algorithm by Blondel et al. was added, see multilevel.community().
- Distance between two community structures: compare.communities().
- Community structure via exact modularity optimization,
  optimal.community().
- Hierarchical random graphs and community finding, porting the code
  from Aaron Clauset. See hrg.game(), hrg.fit(), etc.
- Added the InfoMAP community finding method, thanks to Emmanuel
  Navarro for the code. See infomap.community().

### Shortest paths

- Eccentricity (eccentricity()), and radius (radius()) calculations.
- Shortest path calculations with get.shortest.paths() can now
  return the edges along the shortest paths.
- get.all.shortest.paths() now supports edge weights.

### Centrality

- Centralization scores for degree, closeness, betweenness and
  eigenvector centrality. See centralization.scores().
- Personalized Page-Rank scores, see page.rank().
- Subgraph centrality, subgraph.centrality().
- Authority (authority.score()) and hub (hub.score()) scores support
  edge weights now.
- Support edge weights in betweenness and closeness calculations.
- bonpow(), Bonacich's power centrality and alpha.centrality(),
  Alpha centrality calculations now use sparse matrices by default.
- Eigenvector centrality calculation, evcent() now works for
  directed graphs.
- Betweenness calculation can now use arbitrarily large integers,
  this is required for some lattice-like graphs to avoid overflow.

### Input/output and file formats

- Support the DL file format in graph.read(). See
  http://www.analytictech.com/networks/dataentry.htm.
- Support writing the LEDA file format in write.graph().

### Plotting and layouts

- Star layout: layout.star().
- Layout based on multidimensional scaling, layout.mds().
- New layouts layout.grid() and layout.grid.3d().
- Sugiyama layout algorithm for layered directed acyclic graphs,
  layout.sugiyama().

### Graph generators

- New graph generators: static.fitness.game(), static.power.law.game().
- barabasi.game() was rewritten and it supports three algorithms now,
  the default algorithm does not generate multiple or loop edges.
  The graph generation process can now start from a supplied graph.
- The Watts-Strogatz graph generator, igraph_watts_strogatz() can
  now create graphs without loop edges.

### Others

- Added the Spectral Coarse Graining algorithm, see scg().
- The cohesive.blocks() function was rewritten in C, it is much faster
  now. It has a nicer API, too. See demo("cohesive").
- Added generic breadth-first and depth-first search implementations
  with many callbacks, graph.bfs() and graph_dfs().
- Support vertex and edge coloring in the VF2 (sub)graph isomorphism
  functions (graph.isomorphic.vf2(), graph.count.isomorphisms.vf2(),
  graph.get.isomorphisms.vf2(), graph.subisomorphic.vf2(),
  graph.count.subisomorphisms.vf2(), graph.get.subisomorphisms.vf2()).
- Assortativity coefficient, assortativity(), assortativity.nominal()
  and assortativity.degree().
- Vertex operators that work by vertex names:
  graph.intersection.by.name(), graph.union.by.name(),
  graph.difference.by.name(). Thanks to Magnus Torfason for
  contributing his code!
- Function to calculate a non-induced subgraph: subgraph.edges().
- More comprehensive maximum flow and minimum cut calculation,
  see functions graph.maxflow(), graph.mincut(), stCuts(), stMincuts().
- Check whether a directed graph is a DAG, is.dag().
- has.multiple() to decide whether a graph has multiple edges.
- Added a function to calculate a diversity score for the vertices,
  graph.diversity().
- Graph Laplacian calculation (graph.laplacian()) supports edge
  weights now.
- Biconnected component calculation, biconnected.components()
  now returns the components themselves.
- bipartite.projection() calculates multiplicity of edges.
- Maximum cardinality search: maximum.cardinality.search() and
  chordality test: is.chordal()
- Convex hull computation, convex.hull().
- Contract vertices, contract.vertices().

# igraph 0.5.3

Released November 22, 2009

## Bugs corrected in the R interface

- Some small changes to make 'R CMD check' clean
- Fixed a bug in graph.incidence, the 'directed' and 'mode' arguments
  were not handled correctly
- Betweenness and edge betweenness functions work for graphs with
  many shortest paths now (up to the limit of long long int)
- When compiling the package, the configure script fails if there is
  no C compiler available
- igraph.from.graphNEL creates the right number of loop edges now
- Fixed a bug in bipartite.projection() that caused occasional crashes
  on some systems

# igraph 0.5.2

Released April 10, 2009

See also the release notes at
http://igraph.sf.net/relnotes-0.5.2.html

## New in the R interface

- Added progress bar support to beweenness() and
  betweenness.estimate(), layout.drl()
- Speeded up betweenness estimation
- Speeded up are.connected()
- Johnson's shortest paths algorithm added
- shortest.paths() has now an 'algorithm' argument to choose from the
  various implementations manually
- Always quote symbolic vertex names when printing graphs or edges
- Average nearest neighbor degree calculation, graph.knn()
- Weighted degree (also called strength) calculation, graph.strength()
- Some new functions to support bipartite graphs: graph.bipartite(),
  is.bipartite(), get.incidence(), graph.incidence(),
  bipartite.projection(), bipartite.projection.size()
- Support for plotting curved edges with plot.igraph() and tkplot()
- Added support for weighted graphs in alpha.centrality()
- Added the label propagation community detection algorithm by
  Raghavan et al., label.propagation.community()
- cohesive.blocks() now has a 'cutsetHeuristic' argument to choose
  between two cutset algorithms
- Added a function to "unfold" a tree, unfold.tree()
- New tkplot() arguments to change the drawing area
- Added a minimal GUI, invoke it with tkigraph()
- The DrL layout generator, layout.drl() has a three dimensional mode
  now.

## Bugs corrected in the R interface

- Fixed a bug in VF2 graph isomorphism functions
- Fixed a bug when a sparse adjacency matrix was requested in
  get.adjacency() and the graph was named
- VL graph generator in degree.sequence.game() checks now that
  the sum of the degrees is even
- Many fixes for supporting various compilers, e.g. GCC 4.4 and Sun's
  C compiler
- Fixed memory leaks in graph.automorphisms(), Bellman-Ford
  shortest.paths(), independent.vertex.sets()
- Fix a bug when a graph was imported from LGL and exported to NCOL
  format (#289596)
- cohesive.blocks() creates its temporary file in the session
  temporary directory
- write.graph() and read.graph() now give error messages when unknown
  arguments are given
- The GraphML reader checks the name of the attributes to avoid adding
  a duplicate 'id' attribute
- It is possible to change the 'ncv' ARPACK parameter for
  leading.eigenvector.community()
- Fixed a bug in path.length.hist(), 'unconnected' was wrong
  for unconnected and undirected graphs
- Better handling of attribute assingment via iterators, this is now
  also clarified in the manual
- Better error messages for unknown vertex shapes
- Make R package unload cleanly if unloadNamespace() is used
- Fixed a bug in plotting square shaped vertices (#325244)
- Fixed a bug in graph.adjacency() when the matrix is a sparse matrix
  of class "dgTMatrix"

# igraph 0.5.1

Released July 14, 2008

See also the release notes at
http://igraph.sf.net/relnotes-0.5.1.html

## New in the R interface

- A new layout generator called DrL.
- Uniform sampling of random connected undirected graphs with a
  given degree sequence.
- Edge labels are plotted at 1/3 of the edge, this is better if
  the graph has mutual edges.
- Initial and experimental vertex shape support in 'plot'.
- New function, 'graph.adjlist' creates igraph graphs from
  adjacency lists.
- Conversion to/from graphNEL graphs, from the 'graph' R package.
- Fastgreedy community detection can utilize edge weights now, this
  was missing from the R interface.
- The 'arrow.width' graphical parameter was added.
- graph.data.frame has a new argument 'vertices'.
- graph.adjacency and get.adjacency support sparse matrices,
  the 'Matrix' package is required to use this functionality.
- graph.adjacency adds column/row names as 'name' attribute.
- Weighted shortest paths using Dijkstra's or the Belmann-Ford
  algorithm.
- Shortest path functions return 'Inf' for unreachable vertices.
- New function 'is.mutual' to find mutual edges in a directed graph.
- Added inverse log-weighted similarity measure (a.k.a. Adamic/Adar
  similarity).
- preference.game and asymmetric.preference.game were
  rewritten, they are O(|V|+|E|) now, instead of O(|V|^2).
- Edge weight support in function 'get.shortest.paths', it uses
  Dijkstra's algorithm.

## Bugs corrected in the R interface

- A bug was corrected in write.pajek.bgraph.
- Several bugs were corrected in graph.adjacency.
- Pajek reader bug corrected, used to segfault if '*Vertices'
  was missing.
- Directedness is handled correctly when writing GML files.
  (But note that 'correct' conflicts the standard here.)
- Corrected a bug when calculating weighted, directed PageRank on an
  undirected graph. (Which does not make sense anyway.)
- Several bugs were fixed in the Reingold-Tilford layout to avoid
  edge crossings.
- A bug was fixed in the GraphML reader, when the value of a graph
  attribute was not specified.
- Fixed a bug in the graph isomorphism routine for small (3-4 vertices)
  graphs.
- Corrected the random sampling implementation (igraph_random_sample),
  now it always generates unique numbers. This affects the
  Gnm Erdos-Renyi generator, it always generates simple graphs now.
- The basic igraph constructor (igraph_empty_attrs, all functions
  are expected to call this internally) now checks whether the number
  of vertices is finite.
- The LGL, NCOL and Pajek graph readers handle errors properly now.
- The non-symmetric ARPACK solver returns results in a consistent form
  now.
- The fast greedy community detection routine now checks that the graph
  is simple.
- The LGL and NCOL parsers were corrected to work with all
  kinds of end-of-line encodings.
- Hub & authority score calculations initialize ARPACK parameters now.
- Fixed a bug in the Walktrap community detection routine, when applied
  to unconnected graphs.
- Several small memory leaks were removed, and a big one from the Spinglass
  community structure detection function

# igraph 0.5

Released February 14, 2008

See also the release notes at http://igraph.sf.net/relnotes-0.5.html

## New in the R interface

- The 'rescale', 'asp' and 'frame' graphical parameters were added
- Create graphs from a formula notation (graph.formula)
- Handle graph attributes properly
- Calculate the actual minimum cut for undirected graphs
- Adjacency lists, get.adjlist and get.adjedgelist added
- Eigenvector centrality computation is much faster now
- Proper R warnings, instead of writing the warning to the terminal
- R checks graphical parameters now, the unknown ones are not just
  ignored, but an error message is given
- plot.igraph has an 'add' argument now to compose plots with multiple
  graphs
- plot.igraph supports the 'main' and 'sub' arguments
- layout.norm is public now, it can normalize a layout
- It is possible to supply startup positions to layout generators
- Always free memory when CTRL+C/ESC is pressed, in all operating
  systems
- plot.igraph can plot square vertices now, see the 'shape' parameter
- graph.adjacency rewritten when creating weighted graphs
- We use match.arg whenever possible. This means that character scalar
  options can be abbreviated and they are always case insensitive

- VF2 graph isomorphism routines can check subgraph isomorphism now,
  and they are able to return matching(s)
- The BLISS graph isomorphism algorithm is included in igraph now. See
  canonical.permutation, graph.isomorphic.bliss
- We use ARPACK for eigenvalue/eigenvector calculation. This means that the
  following functions were rewritten: page.rank,
  leading.eigenvector.community.*, evcent. New functions based on
  ARPACK: hub.score, authority.score, arpack.
- Edge weights for Fruchterman-Reingold layout (layout.fruchterman.reingold).
- Line graph calculation (line.graph)
- Kautz and de Bruijn graph generators (graph.kautz, graph.de.bruijn)
- Support for writing graphs in DOT format
- Jaccard and Dice similarity coefficients added (similarity.jaccard,
  similarity.dice)
- Counting the multiplicity of edges (count.multiple)
- The graphopt layout algorithm was added, layout.graphopt
- Generation of "famous" graphs (graph.famous).
- Create graphs from LCF notation (graph.cf).
- Dyad census and triad cencus functions (dyad.census, triad.census)
- Cheking for simple graphs (is.simple)
- Create full citation networks (graph.full.citation)
- Create a histogram of path lengths (path.length.hist)
- Forest fire model added (forest.fire.game)
- DIMACS reader can handle different file types now
- Biconnected components and articulation points (biconnected.components,
  articulation.points)
- Kleinberg's hub and authority scores (hub.score, authority.score)
- as.undirected handles attributes now
- Geometric random graph generator (grg.game) can return the
  coordinates of the vertices
- Function added to convert leading eigenvector community structure result to
  a membership vector (community.le.to.membership)
- Weighted fast greedy community detection
- Weighted page rank calculation
- Functions for estimating closeness, betweenness, edge betweenness by
  introducing a cutoff for path lengths (closeness.estimate,
  betweenness.estimate, edge.betweenness.estimate)
- Weighted modularity calculation
- Function for permuting vertices (permute.vertices)
- Betweenness and closeness calculations are speeded up
- read.graph can handle all possible line terminators now (\r, \n, \r\n, \n\r)
- Error handling was rewritten for walktrap community detection,
  the calculation can be interrupted now
- The maxflow/mincut functions allow to supply NULL pointer for edge
  capacities, implying unit capacities for all edges

## Bugs corrected in the R interface

- Fixed a bug in cohesive.blocks, cohesive blocks were sometimes not
  calculated correctly

# igraph 0.4.5

Released January 1, 2008

New:
- Cohesive block finding in the R interface, thanks to Peter McMahan
  for contributing his code. See James Moody and Douglas R. White,
  2003, in Structural Cohesion and Embeddedness: A Hierarchical
  Conception of Social Groups American Sociological Review 68(1):1-25
- Biconnected components and articulation points.
- R interface: better printing of attributes.
- R interface: graph attributes can be used via '$'.

Bug fixed:
- Erdos-Renyi random graph generators rewritten.

# igraph 0.4.4

Released October 3, 2007

This release should work seamlessly with the new R 2.6.0 version.
Some other bugs were also fixed:
- A bug was fixed in the Erdos-Renyi graph generator, which sometimes
  added an extra vertex.

# igraph 0.4.3

Released August 13, 2007

The next one in the sequence of bugfix releases. Thanks to many people
sending bug reports. Here are the changes:
- Some memory leaks removed when using attributes from R or Python.
- GraphML parser: entities and character data in multiple chunks are
  now handled correctly.
- A bug corrected in edge betweenness community structure detection,
  it failed if called many times from the same program/session.
- Edge betweeness community structure: handle unconnected graphs properly.
- Fixed bug related to fast greedy community detection in unconnected graphs.
- Use a different kind of parser (Push) for reading GraphML
  files. This is almost invisible for users but fixed a
  nondeterministic bug when reading in GraphML files.
- R interface: plot now handles properly if called with a vector as
  the edge.width argument for directed graphs.
- R interface: bug (typo) corrected for walktrap.community and
  weighted graphs.

# igraph 0.4.2

Released June 7, 2007

This is another bugfix release, as there was a serious bug in the
R package of the previous version: it could not read and write graphs
to files in any format under MS Windows.

Some other bits added:
- circular Reingold-Tilford layout generator for trees
- corrected a bug, Pajek files are written properly under MS Windows now.
- arrow.size graphical edge parameter added in the R interface.

# igraph 0.4.1

Released May 23, 2007

This is a minor release, it corrects a number of bugs, mostly in the
R package.

# igraph 0.4

Released May 21, 2007

The major new additions in this release is a bunch of community
detection algorithms and support for the GML file format. Here
is the complete list of changes:

## New in the R interface

- as the internal representation changed, graphs stored with 'save'
  with an older igraph version cannot be read back with the new
  version reliably.
- neighbors returns ordered lists
- is.loop and is.multiple were added

- topological sorting
- VF2 isomorphism algorithm
- support for reading graphs from the Graph Database for isomorphism
- graph.mincut can calculate the actual minimum cut
- girth calculation added, thanks to Keith Briggs
- support for reading and writing GML files

- Walktrap community detection algorithm added, thanks to Matthieu Latapy
  and Pascal Pons
- edge betweenness based community detection algorithm added
- fast greedy algorithm for community detection by Clauset et al. added
  thanks to Aaron Clauset for sharing his code
- leading eigenvector community detection algorithm by Mark Newman added
- functions for creating dendrograms from the output of the
  community detection algorithms added
- community.membership supporting function added, creates
  a membership vector from a community structure merge tree
- modularity calculation added

- graphics parameter handling is completely rewritten, uniform handling
  of colors and fonts, make sure you read ?igraph.plotting
- new plotting parameter for edges: arrow.mode
- a bug corrected when playing a nonlinear barabasi.game
- better looking plotting in 3d using rglplot: edges are 3d too
- rglplot layout is allowed to be two dimensional now
- rglplot suspends updates while drawing, this makes it faster
- loop edges are correctly plotted by all three plotting functions

- better printing of attributes when printing graphs
- summary of a graph prints attribute names
- is.igraph rewritten to make it possible to inherit from the 'igraph' class
- somewhat better looking progress meter for functions which support it

## Others

- many functions benefit from the new internal representation and are
  faster now: transitivity, reciprocity, graph operator functions like
  intersection and union, etc.

## Bugs corrected

- corrected a bug when reading Pajek files: directed graphs were read
  as undirected

# igraph 0.3.2

Released Dec 19, 2006

This is a new major release, it contains many new things:

## Changes in the R interface

- bonpow function ported from SNA to calculate Bonacich power centrality
- get.adjacency supports attributes now, this means that it sets the
  colnames  and rownames attributes and can return attribute values in
  the matrix instead of 0/1
- grg.game, geometric random graphs
- graph.density, graph density calculation
- edge and vertex attributes can be added easily now when added new
  edges with add.edges or new vertices with add.vertices
- graph.data.frame creates graph from data frames, this can be used to
  create graphs with edge attributes easily
- plot.igraph and tkplot can plot self-loop edges now
- graph.edgelist to create a graph from an edge list, can also handle
  edge lists with symbolic names
- get.edgelist has now a 'names' argument and can return symbolic
  vertex names instead of vertex ids, by default id uses the 'name'
  vertex attribute is returned
- printing graphs on screen also prints symbolic symbolic names
  (the 'name' attribute if present)
- maximum flow and minimum cut functions: graph.maxflow, graph.mincut
- vertex and edge connectivity: edge.connectivity, vertex.connectivity
- edge and vertex disjoint paths: edge.disjoint.paths,
  vertex.disjoint.paths
- White's cohesion and adhesion measure: graph.adhesion, graph.cohesion
- dimacs file format added
- as.directed handles attributes now
- constraint corrected, it handles weighted graphs as well now
- weighted attribute to graph.adjacency
- spinglass-based community structure detection, the Joerg Reichardt --
  Stefan Bornholdt algorithm added: spinglass.community
- graph.extended.chordal.ring, extended chordal ring generation
- no.clusters calculates the number of clusters without calculating
  the clusters themselves
- minimum spanning tree functions updated to keep attributes
- transitivity can calculate local transitivity as well
- neighborhood related functions added: neighborhood,
  neighborhood.size, graph.neighborhood
- new graph generators based on vertex types: preference.game and
  asymmetric.preference.game

## Bugs corrected

- attribute handling bug when deleting edges corrected
- GraphML escaping and NaN handling corrected
- bug corrected to make it possible compile the R package without the
  libxml2 library
- a bug in Erdos-Renyi graph generation corrected: it had problems
  with generating large directed graphs
- bug in constraint calculation corrected, it works well now
- fixed memory leaks in the GraphML reader
- error handling bug corrected in the GraphML reader
- bug corrected in R version of graph.laplacian when normalized
  Laplacian is requested
- memory leak corrected in get.all.shortest.paths in the R package

# igraph 0.2.1

Released Aug 23, 2006

This is a bug-fix release. Bugs fixed:
- reciprocity corrected to avoid segfaults
- some docs updates
- various R package updates to make it conform to the CRAN rules

# igraph 0.2

Released Aug 18, 2006

Release time at last! There are many new things in igraph 0.2, the
most important ones:
- reading writing Pajek and GraphML formats with attributes
  (not all Pajek and GraphML files are supported, see documentation
  for details)
- the RANDEDU fast motif search algorithm is implemented
- many new graph generators, both games and regular graphs
- many new structural properties: transitivity, reciprocity, etc.
- graph operators: union, intersection, difference, structural holes, etc.
- conversion between directed and undirected graphs
- new layout algorithms for trees and large graphs, 3D layouts
and many more.

New things specifically in the R package:
- support for CTRL+C
- new functions: Graph Laplacian, Burt's constraint, etc.
- vertex/edge sequences totally rewritten, smart indexing (see manual)
- new R manual and tutorial: `Network Analysis with igraph', still
  under development but useful
- very basic 3D plotting using OpenGL

Although this release was somewhat tested on Linux, MS Windows, Mac
OSX, Solaris 8 and FreeBSD, no heavy testing was done, so it might
contain bugs, and we kindly ask you to send bug reports to make igraph
better.

# igraph 0.1

Released Jan 30, 2006

After about a year of development this is the first "official" release
of the igraph library. This release should be considered as beta
software, but it should be useful in general. Please send your
questions and comments.
