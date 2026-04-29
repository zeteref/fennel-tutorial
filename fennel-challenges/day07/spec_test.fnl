(local sol (require :solution))

(describe "Day 7 — BST (Binary Search Tree)"
  (fn []

    (it "contains? returns false on empty tree"
      (fn []
        (assert.is_false (sol.bst/contains? nil 5))))

    (it "insert into empty tree — contains? returns true"
      (fn []
        (let [t (sol.bst/insert nil 42)]
          (assert.is_true (sol.bst/contains? t 42)))))

    (it "contains? returns false for value not in tree"
      (fn []
        (let [t (sol.bst/insert (sol.bst/insert nil 10) 20)]
          (assert.is_false (sol.bst/contains? t 15)))))

    (it "insert is purely functional — original tree not mutated"
      (fn []
        (let [t1 (sol.bst/insert nil 5)
              _  (sol.bst/insert t1 3)]
          (assert.is_false (sol.bst/contains? t1 3)))))

    (it "duplicate insert does not modify the tree (same to-sorted)"
      (fn []
        (let [t1 (sol.bst/insert nil 5)
              t2 (sol.bst/insert t1 5)]
          (assert.are.same (sol.bst/to-sorted t1) (sol.bst/to-sorted t2)))))

    (it "to-sorted returns empty sequence for nil tree"
      (fn []
        (assert.are.same [] (sol.bst/to-sorted nil))))

    (it "to-sorted returns values in ascending order"
      (fn []
        (let [t (sol.bst/insert
                  (sol.bst/insert
                    (sol.bst/insert
                      (sol.bst/insert
                        (sol.bst/insert nil 5) 3) 7) 1) 9)]
          (assert.are.same [1 3 5 7 9] (sol.bst/to-sorted t)))))

    (it "to-sorted on single node returns [val]"
      (fn []
        (let [t (sol.bst/insert nil 42)]
          (assert.are.same [42] (sol.bst/to-sorted t)))))

    (it "min returns nil on empty tree"
      (fn []
        (assert.is_nil (sol.bst/min nil))))

    (it "min returns the only value on single-node tree"
      (fn []
        (let [t (sol.bst/insert nil 7)]
          (assert.are.equal 7 (sol.bst/min t)))))

    (it "min returns leftmost value"
      (fn []
        (let [t (sol.bst/insert
                  (sol.bst/insert
                    (sol.bst/insert
                      (sol.bst/insert
                        (sol.bst/insert nil 50) 30) 70) 20) 40)]
          (assert.are.equal 20 (sol.bst/min t)))))

    (it "max returns nil on empty tree"
      (fn []
        (assert.is_nil (sol.bst/max nil))))

    (it "max returns rightmost value"
      (fn []
        (let [t (sol.bst/insert
                  (sol.bst/insert
                    (sol.bst/insert
                      (sol.bst/insert
                        (sol.bst/insert nil 50) 30) 70) 60) 80)]
          (assert.are.equal 80 (sol.bst/max t)))))

    (it "height is 0 for empty tree"
      (fn []
        (assert.are.equal 0 (sol.bst/height nil))))

    (it "height is 1 for single node"
      (fn []
        (let [t (sol.bst/insert nil 10)]
          (assert.are.equal 1 (sol.bst/height t)))))

    (it "height is 2 for root + one child"
      (fn []
        (let [t (sol.bst/insert (sol.bst/insert nil 10) 5)]
          (assert.are.equal 2 (sol.bst/height t)))))

    (it "height computes correctly for balanced tree"
      (fn []
        (let [t (sol.bst/insert
                  (sol.bst/insert
                    (sol.bst/insert
                      (sol.bst/insert
                        (sol.bst/insert
                          (sol.bst/insert
                            (sol.bst/insert nil 4) 2) 6) 1) 3) 5) 7)]
          (assert.are.equal 3 (sol.bst/height t)))))

    (it "height of degenerate (linked-list) tree is node count"
      (fn []
        (let [t (sol.bst/insert
                  (sol.bst/insert
                    (sol.bst/insert
                      (sol.bst/insert
                        (sol.bst/insert nil 1) 2) 3) 4) 5)]
          (assert.are.equal 5 (sol.bst/height t)))))

    (it "insert works correctly with negative numbers"
      (fn []
        (let [t (sol.bst/insert
                  (sol.bst/insert
                    (sol.bst/insert
                      (sol.bst/insert nil 0) -5) 5) -10)]
          (assert.are.same [-10 -5 0 5] (sol.bst/to-sorted t)))))

    (it "large tree operations work correctly"
      (fn []
        (var t nil)
        (for [i 1 50]
          (set t (sol.bst/insert t i)))
        (assert.are.equal 50 (sol.bst/height t))
        (assert.are.equal 1 (sol.bst/min t))
        (assert.are.equal 50 (sol.bst/max t))
        (assert.is_true (sol.bst/contains? t 25))
        (assert.is_false (sol.bst/contains? t 51))))))
