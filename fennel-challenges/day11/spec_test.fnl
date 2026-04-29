(local sol (require :solution))

(describe "Day 11 — Directed Graph"
  (fn []

    (it "new graph has node-count 0"
      (fn []
        (let [g (sol.Graph.new)]
          (assert.are.equal 0 (g:node-count)))))

    (it "new graph has edge-count 0"
      (fn []
        (let [g (sol.Graph.new)]
          (assert.are.equal 0 (g:edge-count)))))

    (it "add-node returns incrementing ids starting from 0"
      (fn []
        (let [g (sol.Graph.new)]
          (assert.are.equal 0 (g:add-node))
          (assert.are.equal 1 (g:add-node))
          (assert.are.equal 2 (g:add-node))
          (assert.are.equal 3 (g:node-count)))))

    (it "neighbors on nonexistent node raises error"
      (fn []
        (let [g (sol.Graph.new)
              (ok err) (pcall #(g:neighbors 99))]
          (assert.is_false ok)
          (assert.matches "not found" err))))

    (it "add-edge raises error for nonexistent 'from' node"
      (fn []
        (let [g (sol.Graph.new)
              _ (g:add-node)  ; node 0
              (ok err) (pcall #(g:add-edge 99 0))]
          (assert.is_false ok)
          (assert.matches "not found" err))))

    (it "add-edge raises error for nonexistent 'to' node"
      (fn []
        (let [g (sol.Graph.new)
              _ (g:add-node)  ; node 0
              (ok err) (pcall #(g:add-edge 0 99))]
          (assert.is_false ok)
          (assert.matches "not found" err))))

    (it "neighbors returns empty sequence for node with no edges"
      (fn []
        (let [g (sol.Graph.new)]
          (g:add-node)
          (assert.are.same [] (g:neighbors 0)))))

    (it "neighbors returns correct outgoing edges"
      (fn []
        (let [g (sol.Graph.new)]
          (g:add-node)  ; 0
          (g:add-node)  ; 1
          (g:add-node)  ; 2
          (g:add-node)  ; 3
          (g:add-edge 0 1)
          (g:add-edge 0 2)
          (g:add-edge 0 3)
          (assert.are.same [1 2 3] (g:neighbors 0)))))

    (it "add-edge increments edge count"
      (fn []
        (let [g (sol.Graph.new)]
          (g:add-node)
          (g:add-node)
          (g:add-node)
          (g:add-edge 0 1)
          (g:add-edge 1 2)
          (g:add-edge 2 0)
          (assert.are.equal 3 (g:edge-count)))))

    (it "has-node? returns false for missing node"
      (fn []
        (let [g (sol.Graph.new)]
          (assert.is_false (g:has-node? 0)))))

    (it "has-node? returns true for existing node"
      (fn []
        (let [g (sol.Graph.new)]
          (g:add-node)
          (assert.is_true (g:has-node? 0)))))

    (it "has-cycle? returns false on empty graph"
      (fn []
        (let [g (sol.Graph.new)]
          (assert.is_false (g:has-cycle?)))))

    (it "has-cycle? returns false for isolated nodes"
      (fn []
        (let [g (sol.Graph.new)]
          (g:add-node)
          (g:add-node)
          (g:add-node)
          (assert.is_false (g:has-cycle?)))))

    (it "has-cycle? returns false for linear chain"
      (fn []
        (let [g (sol.Graph.new)]
          (g:add-node)  ; 0
          (g:add-node)  ; 1
          (g:add-node)  ; 2
          (g:add-edge 0 1)
          (g:add-edge 1 2)
          (assert.is_false (g:has-cycle?)))))

    (it "has-cycle? returns true for 3-node cycle"
      (fn []
        (let [g (sol.Graph.new)]
          (g:add-node)  ; 0
          (g:add-node)  ; 1
          (g:add-node)  ; 2
          (g:add-edge 0 1)
          (g:add-edge 1 2)
          (g:add-edge 2 0)
          (assert.is_true (g:has-cycle?)))))

    (it "has-cycle? returns true for self-edge"
      (fn []
        (let [g (sol.Graph.new)]
          (g:add-node)  ; 0
          (g:add-edge 0 0)
          (assert.is_true (g:has-cycle?)))))

    (it "has-cycle? detects cycle in larger graph"
      (fn []
        (let [g (sol.Graph.new)]
          (g:add-node)  ; 0
          (g:add-node)  ; 1
          (g:add-node)  ; 2
          (g:add-node)  ; 3
          (g:add-node)  ; 4
          (g:add-edge 0 1)
          (g:add-edge 1 2)
          (g:add-edge 2 3)
          (g:add-edge 3 1)  ; creates 1→2→3→1 cycle
          (assert.is_true (g:has-cycle?)))))

    (it "has-cycle? returns false for tree-shaped graph"
      (fn []
        (let [g (sol.Graph.new)]
          (g:add-node)  ; 0
          (g:add-node)  ; 1
          (g:add-node)  ; 2
          (g:add-node)  ; 3
          (g:add-node)  ; 4
          (g:add-edge 0 1)
          (g:add-edge 0 2)
          (g:add-edge 1 3)
          (g:add-edge 1 4)
          (assert.is_false (g:has-cycle?)))))

    (it "topo-sort returns empty sequence for empty graph"
      (fn []
        (let [g (sol.Graph.new)]
          (assert.are.same [] (g:topo-sort)))))

    (it "topo-sort returns correct order for linear chain"
      (fn []
        (let [g (sol.Graph.new)]
          (g:add-node)  ; 0
          (g:add-node)  ; 1
          (g:add-node)  ; 2
          (g:add-edge 0 1)
          (g:add-edge 1 2)
          (assert.are.same [0 1 2] (g:topo-sort)))))

    (it "topo-sort returns correct order for DAG with branching"
      (fn []
        (let [g (sol.Graph.new)]
          (g:add-node)  ; 0
          (g:add-node)  ; 1
          (g:add-node)  ; 2
          (g:add-node)  ; 3
          (g:add-edge 0 1)
          (g:add-edge 0 2)
          (g:add-edge 1 3)
          (g:add-edge 2 3)
          (let [order (g:topo-sort)]
              ;; 0 must come before 1 and 2; 1 and 2 before 3
              (assert.are.equal 0 (. order 1))
              (assert.are.equal 3 (. order 4))
              ;; 1 and 2 in any order between 0 and 3
              (assert.are.equal 4 (length order))))))

    (it "topo-sort returns nil for graph with cycle"
      (fn []
        (let [g (sol.Graph.new)]
          (g:add-node)  ; 0
          (g:add-node)  ; 1
          (g:add-node)  ; 2
          (g:add-edge 0 1)
          (g:add-edge 1 2)
          (g:add-edge 2 0)
          (assert.is_nil (g:topo-sort)))))

    (it "multiple edges between same nodes are counted separately"
      (fn []
        (let [g (sol.Graph.new)]
          (g:add-node)
          (g:add-node)
          (g:add-edge 0 1)
          (g:add-edge 0 1)  ; duplicated
          (assert.are.equal 2 (g:edge-count))
          (assert.are.same [1 1] (g:neighbors 0)))))))
