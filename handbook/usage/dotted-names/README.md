# Dotted function names

The deprecated function names with dots, such as `graph.adjacency()`, and the snake_case names to call instead.

**The table is the code's.**
Each row comes from the `lifecycle::deprecate_*()` call through which a function in `R/` deprecates itself,
or from a dotted alias bound to such a function.
After a deprecation changes, `Rscript tools/dotted-names.R`, run from the package root, rewrites the table.
In the State column, a deprecated function still works and warns.
A soft-deprecated one warns only when called from the global environment or a test,
and a defunct one throws an error that names the replacement.
"Deprecated in" is the version the call stamps into that message.

**Not listed.**
Exported dotted names missing from the table, such as the S3 method `print.igraph()`, call no deprecation and keep working.
A name removed from `R/`, such as `get.edge()`, leaves the table with it, and `NEWS.md` records the removal.

<!-- BEGIN GENERATED: tools/dotted-names.R -->

| Dotted name | Use instead | State | Deprecated in |
|---|---|---|---|
| `add.edges()` | `add_edges()` | deprecated | 2.0.0 |
| `add.vertex.shape()` | `add_shape()` | deprecated | 2.0.0 |
| `add.vertices()` | `add_vertices()` | deprecated | 2.0.0 |
| `adjacent.triangles()` | `count_triangles()` | deprecated | 2.0.0 |
| `alpha.centrality()` | `alpha_centrality()` | deprecated | 2.0.0 |
| `are.connected()` | `are_adjacent()` | deprecated | 2.0.0 |
| `articulation.points()` | `articulation_points()` | deprecated | 2.0.0 |
| `as.directed()` | `as_directed()` | deprecated | 2.1.0 |
| `as.undirected()` | `as_undirected()` | deprecated | 2.1.0 |
| `assortativity.nominal()` | `assortativity_nominal()` | deprecated | 2.0.0 |
| `autocurve.edges()` | `curve_multiple()` | deprecated | 2.0.0 |
| `average.path.length()` | `mean_distance()` | deprecated | 2.0.0 |
| `barabasi.game()` | `sample_pa()` | deprecated | 2.0.0 |
| `betweenness.estimate()` | `betweenness()` with the cutoff argument | deprecated | 1.6.0 |
| `bipartite.mapping()` | `bipartite_mapping()` | deprecated | 2.0.0 |
| `bipartite.projection()` | `bipartite_projection()` | deprecated | 2.0.0 |
| `centralization.betweenness()` | `centr_betw()` | deprecated | 2.0.0 |
| `centralization.closeness()` | `centr_clo()` | deprecated | 2.0.0 |
| `centralization.degree()` | `centr_degree()` | deprecated | 2.0.0 |
| `centralization.evcent()` | `centr_eigen()` | deprecated | 2.0.0 |
| `closeness.estimate()` | `closeness()` with the cutoff argument | deprecated | 1.6.0 |
| `cluster.distribution()` | `component_distribution()` | deprecated | 2.0.0 |
| `contract.vertices()` | `contract()` | deprecated | 2.0.0 |
| `decompose.graph()` | `decompose()` | deprecated | 2.0.0 |
| `degree.distribution()` | `degree_distribution()` | deprecated | 2.0.0 |
| `degree.sequence.game()` | `sample_degseq()` | deprecated | 2.0.0 |
| `delete.edges()` | `delete_edges()` | deprecated | 2.0.0 |
| `delete.vertices()` | `delete_vertices()` | deprecated | 2.0.0 |
| `dyad.census()` | `dyad_census()` | deprecated | 2.0.0 |
| `edge.betweenness()` | `edge_betweenness()` | deprecated | 2.0.0 |
| `edge.betweenness.community()` | `cluster_edge_betweenness()` | deprecated | 2.0.0 |
| `edge.betweenness.estimate()` | `edge_betweenness()` with the cutoff argument | deprecated | 1.6.0 |
| `edge.connectivity()` | `edge_connectivity()` | deprecated | 2.0.0 |
| `erdos.renyi.game()` | `sample_gnp()` or `sample_gnm()` | deprecated | 0.8.0 |
| `farthest.nodes()` | `farthest_vertices()` | deprecated | 2.0.0 |
| `fastgreedy.community()` | `cluster_fast_greedy()` | deprecated | 2.0.0 |
| `get.adjacency()` | `as_adjacency_matrix()` | deprecated | 2.0.0 |
| `get.all.shortest.paths()` | `all_shortest_paths()` | deprecated | 2.0.0 |
| `get.data.frame()` | `as_data_frame()` | deprecated | 2.0.0 |
| `get.diameter()` | `get_diameter()` | deprecated | 2.0.0 |
| `get.edge.attribute()` | `edge_attr()` | deprecated | 2.0.0 |
| `get.edge.ids()` | `get_edge_ids()` | deprecated | 2.1.0 |
| `get.edgelist()` | `as_edgelist()` | deprecated | 2.0.0 |
| `get.graph.attribute()` | `graph_attr()` | deprecated | 2.0.0 |
| `get.incidence()` | `as_biadjacency_matrix()` | deprecated | 2.0.0 |
| `get.shortest.paths()` | `shortest_paths()` | deprecated | 2.0.0 |
| `get.vertex.attribute()` | `vertex_attr()` | deprecated | 2.0.0 |
| `graph.adjacency()` | `graph_from_adjacency_matrix()` | deprecated | 2.0.0 |
| `graph.adjlist()` | `graph_from_adj_list()` | deprecated | 2.0.0 |
| `graph.bfs()` | `bfs()` | deprecated | 2.0.0 |
| `graph.bipartite()` | `make_bipartite_graph()` | deprecated | 2.1.0 |
| `graph.complementer()` | `complementer()` | deprecated | 2.0.0 |
| `graph.coreness()` | `coreness()` | deprecated | 2.0.0 |
| `graph.data.frame()` | `graph_from_data_frame()` | deprecated | 2.0.0 |
| `graph.density()` | `edge_density()` | deprecated | 2.0.0 |
| `graph.dfs()` | `dfs()` | deprecated | 2.0.0 |
| `graph.difference()` | `difference()` | deprecated | 2.0.0 |
| `graph.disjoint.union()` | `disjoint_union()` | deprecated | 2.0.0 |
| `graph.edgelist()` | `graph_from_edgelist()` | deprecated | 2.0.0 |
| `graph.empty()` | `make_empty_graph()` | deprecated | 2.1.0 |
| `graph.famous()` | `make_graph()` | deprecated | 2.1.0 |
| `graph.formula()` | `graph_from_literal()` | deprecated | 2.1.0 |
| `graph.full()` | `make_full_graph()` | deprecated | 2.1.0 |
| `graph.incidence()` | `graph_from_biadjacency_matrix()` | deprecated | 2.0.0 |
| `graph.intersection()` | `intersection()` | deprecated | 2.0.0 |
| `graph.laplacian()` | `laplacian_matrix()` | deprecated | 2.0.0 |
| `graph.lattice()` | `make_lattice()` | deprecated | 2.1.0 |
| `graph.maxflow()` | `max_flow()` | deprecated | 2.0.0 |
| `graph.neighborhood()` | `make_ego_graph()` | deprecated | 2.0.0 |
| `graph.ring()` | `make_ring()` | deprecated | 2.1.0 |
| `graph.strength()` | `strength()` | deprecated | 2.0.0 |
| `graph.union()` | `union.igraph()` | deprecated | 2.0.0 |
| `hub.score()` | `hits_scores()` | defunct | 2.0.0 |
| `igraph.from.graphNEL()` | `graph_from_graphnel()` | deprecated | 2.0.0 |
| `igraph.options()` | `igraph_options()` | deprecated | 2.0.0 |
| `igraph.shape.noclip()` | `shape_noclip()` | deprecated | 2.0.0 |
| `igraph.to.graphNEL()` | `as_graphnel()` | deprecated | 2.0.0 |
| `induced.subgraph()` | `induced_subgraph()` | deprecated | 2.0.0 |
| `infomap.community()` | `cluster_infomap()` | deprecated | 2.0.0 |
| `is.bipartite()` | `is_bipartite()` | deprecated | 2.0.0 |
| `is.chordal()` | `is_chordal()` | deprecated | 2.0.0 |
| `is.connected()` | `is_connected()` | deprecated | 2.0.0 |
| `is.dag()` | `is_dag()` | deprecated | 2.0.0 |
| `is.directed()` | `is_directed()` | deprecated | 2.0.0 |
| `is.hierarchical()` | `is_hierarchical()` | deprecated | 2.0.0 |
| `is.igraph()` | `is_igraph()` | deprecated | 2.0.0 |
| `is.loop()` | `which_loop()` | deprecated | 2.0.0 |
| `is.multiple()` | `which_multiple()` | deprecated | 2.0.0 |
| `is.mutual()` | `which_mutual()` | deprecated | 2.0.0 |
| `is.named()` | `is_named()` | deprecated | 2.0.0 |
| `is.simple()` | `is_simple()` | deprecated | 2.0.0 |
| `is.weighted()` | `is_weighted()` | deprecated | 2.0.0 |
| `label.propagation.community()` | `cluster_label_prop()` | deprecated | 2.0.0 |
| `largest.cliques()` | `largest_cliques()` | deprecated | 2.0.0 |
| `layout.auto()` | `layout_nicely()` | deprecated | 2.0.0 |
| `layout.bipartite()` | `layout_as_bipartite()` | deprecated | 2.0.0 |
| `layout.circle()` | `layout_in_circle()` | deprecated | 2.1.0 |
| `layout.davidson.harel()` | `layout_with_dh()` | deprecated | 2.0.0 |
| `layout.fruchterman.reingold()` | `layout_with_fr()` | deprecated | 2.1.0 |
| `layout.fruchterman.reingold.grid()` | `layout_with_fr()` | defunct | 2.1.0 |
| `layout.graphopt()` | `layout_with_graphopt()` | deprecated | 2.0.0 |
| `layout.kamada.kawai()` | `layout_with_kk()` | deprecated | 2.1.0 |
| `layout.lgl()` | `layout_with_lgl()` | deprecated | 2.1.0 |
| `layout.mds()` | `layout_with_mds()` | deprecated | 2.0.0 |
| `layout.norm()` | `norm_coords()` | deprecated | 2.0.0 |
| `layout.random()` | `layout_randomly()` | deprecated | 2.1.0 |
| `layout.reingold.tilford()` | `layout_as_tree()` | deprecated | 2.1.0 |
| `layout.sphere()` | `layout_on_sphere()` | deprecated | 2.1.0 |
| `layout.spring()` | `layout_with_fr()` | defunct | 2.1.0 |
| `layout.svd()` | `layout_with_fr()` | defunct | 2.1.0 |
| `leading.eigenvector.community()` | `cluster_leading_eigen()` | deprecated | 2.0.0 |
| `line.graph()` | `make_line_graph()` | deprecated | 2.1.0 |
| `list.edge.attributes()` | `edge_attr_names()` | deprecated | 2.0.0 |
| `list.vertex.attributes()` | `vertex_attr_names()` | deprecated | 2.0.0 |
| `maximal.cliques()` | `max_cliques()` | deprecated | 2.0.0 |
| `minimal.st.separators()` | `min_st_separators()` | deprecated | 2.0.0 |
| `minimum.spanning.tree()` | `mst()` | deprecated | 2.0.0 |
| `multilevel.community()` | `cluster_louvain()` | deprecated | 2.0.0 |
| `no.clusters()` | `count_components()` | deprecated | 2.0.0 |
| `page.rank()` | `page_rank()` | deprecated | 2.0.0 |
| `permute.vertices()` | `permute()` | deprecated | 2.0.0 |
| `piecewise.layout()` | `layout_components()` | deprecated | 2.0.0 |
| `random.graph.game()` | `sample_gnp()` or `sample_gnm()` | deprecated | 0.8.0 |
| `read.graph()` | `read_graph()` | deprecated | 2.0.0 |
| `remove.edge.attribute()` | `delete_edge_attr()` | deprecated | 2.0.0 |
| `remove.graph.attribute()` | `delete_graph_attr()` | deprecated | 2.0.0 |
| `remove.vertex.attribute()` | `delete_vertex_attr()` | deprecated | 2.0.0 |
| `running.mean()` | `running_mean()` | deprecated | 2.0.0 |
| `set.edge.attribute()` | `set_edge_attr()` | deprecated | 2.0.0 |
| `set.graph.attribute()` | `set_graph_attr()` | deprecated | 2.0.0 |
| `set.vertex.attribute()` | `set_vertex_attr()` | deprecated | 2.0.0 |
| `shortest.paths()` | `distances()` | deprecated | 2.0.0 |
| `spinglass.community()` | `cluster_spinglass()` | deprecated | 2.0.0 |
| `subgraph.centrality()` | `subgraph_centrality()` | deprecated | 2.0.0 |
| `subgraph.edges()` | `subgraph_from_edges()` | deprecated | 2.1.0 |
| `topological.sort()` | `topo_sort()` | deprecated | 2.0.0 |
| `unfold.tree()` | `unfold_tree()` | deprecated | 2.0.0 |
| `vertex.shapes()` | `shapes()` | deprecated | 2.0.0 |
| `walktrap.community()` | `cluster_walktrap()` | deprecated | 2.0.0 |
| `watts.strogatz.game()` | `sample_smallworld()` | deprecated | 2.0.0 |
| `write.graph()` | `write_graph()` | deprecated | 2.0.0 |

<!-- END GENERATED: tools/dotted-names.R -->

*To deepen: a check that fails when the table no longer matches the code.*
