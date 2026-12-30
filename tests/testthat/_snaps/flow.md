# min_cut() error says source and target go together (#3206)

    Code
      min_cut(g_ring, source = 1)
    Condition
      Error in `min_cut()`:
      ! `source` and `target` must be given together, or both omitted.

---

    Code
      min_cut(g_ring, target = 1)
    Condition
      Error in `min_cut()`:
      ! `source` and `target` must be given together, or both omitted.

# st_cuts errors work

    Code
      st_cuts(g_path, source = "a", target = NULL)
    Condition
      Error in `st_cuts()`:
      ! `target` must specify exactly one vertex, not 0.

---

    Code
      st_cuts(g_path, source = NULL, target = "a")
    Condition
      Error in `st_cuts()`:
      ! `source` must specify exactly one vertex, not 0.

---

    Code
      st_min_cuts(g_path, source = "a", target = NULL)
    Condition
      Error in `st_min_cuts()`:
      ! `target` must specify exactly one vertex, not 0.

---

    Code
      st_min_cuts(g_path, source = NULL, target = "a")
    Condition
      Error in `st_min_cuts()`:
      ! `source` must specify exactly one vertex, not 0.

# vertex_connectivity error works

    Code
      vertex_connectivity(g_path, source = 1)
    Condition
      Error in `vertex_connectivity()`:
      ! `source` and `target` must be given together, or both omitted.

# edge_connectivity error works

    Code
      edge_connectivity(g_path, source = 1)
    Condition
      Error in `edge_connectivity()`:
      ! `source` and `target` must be given together, or both omitted.

# edge_disjoint_paths error works

    Code
      edge_disjoint_paths(g_path, source = 1, target = NULL)
    Condition
      Error in `edge_disjoint_paths()`:
      ! Both source and target must be given

---

    Code
      edge_disjoint_paths(g_path, source = NULL, target = 1)
    Condition
      Error in `edge_disjoint_paths()`:
      ! Both source and target must be given

# vertex_disjoint_paths error works

    Code
      vertex_disjoint_paths(g_path, source = 1)
    Condition
      Error in `vertex_disjoint_paths()`:
      ! Both source and target must be given

---

    Code
      vertex_disjoint_paths(g_path, source = 1)
    Condition
      Error in `vertex_disjoint_paths()`:
      ! Both source and target must be given

# dominator_tree errors work

    Code
      dominator_tree(g_tree)
    Condition
      Error in `dominator_tree()`:
      ! `root` must be specified.

---

    Code
      dominator_tree(g_tree, root = NULL)
    Condition
      Error in `dominator_tree()`:
      ! `root` must be specified.

# min_st_separators() works for the note case

    Code
      min_st_separators(g_note)
    Output
      [[1]]
      + 1/5 vertex, named:
      [1] 1
      
      [[2]]
      + 2/5 vertices, named:
      [1] 2 4
      
      [[3]]
      + 2/5 vertices, named:
      [1] 1 3
      

