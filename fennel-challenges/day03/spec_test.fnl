(local sol (require :solution))

(describe "Day 3 — Destructuring and match"
  (fn []

    ;; --- classify-point ---
    (describe "classify-point"
      (fn []
        (it "returns :origin for {:x 0 :y 0}"
          (fn []
            (assert.are.equal :origin (sol.classify-point {:x 0 :y 0}))))

        (it "returns :on-x-axis for point on x-axis (positive x)"
          (fn []
            (assert.are.equal :on-x-axis (sol.classify-point {:x 3 :y 0}))))

        (it "returns :on-x-axis for point on x-axis (negative x)"
          (fn []
            (assert.are.equal :on-x-axis (sol.classify-point {:x -7 :y 0}))))

        (it "returns :on-y-axis for point on y-axis (positive y)"
          (fn []
            (assert.are.equal :on-y-axis (sol.classify-point {:x 0 :y 5}))))

        (it "returns :on-y-axis for point on y-axis (negative y)"
          (fn []
            (assert.are.equal :on-y-axis (sol.classify-point {:x 0 :y -3}))))

        (it "returns :quadrant-one for x>0 y>0"
          (fn []
            (assert.are.equal :quadrant-one (sol.classify-point {:x 1 :y 1}))))

        (it "returns :quadrant-two for x<0 y>0"
          (fn []
            (assert.are.equal :quadrant-two (sol.classify-point {:x -1 :y 1}))))

        (it "returns :quadrant-three for x<0 y<0"
          (fn []
            (assert.are.equal :quadrant-three (sol.classify-point {:x -1 :y -1}))))

        (it "returns :quadrant-four for x>0 y<0"
          (fn []
            (assert.are.equal :quadrant-four (sol.classify-point {:x 1 :y -1}))))))

    ;; --- sum-nested ---
    (describe "sum-nested"
      (fn []
        (it "returns 0 for nil tree"
          (fn []
            (assert.are.equal 0 (sol.sum-nested nil))))

        (it "returns the value for a single-node tree"
          (fn []
            (assert.are.equal 5 (sol.sum-nested {:val 5}))))

        (it "sums a simple two-child tree"
          (fn []
            (assert.are.equal 6
              (sol.sum-nested {:val 1 :left {:val 2} :right {:val 3}}))))

        (it "sums a left-heavy deep tree"
          (fn []
            (assert.are.equal 6
              (sol.sum-nested {:val 1 :left {:val 2 :left {:val 3}}}))))

        (it "sums a right-heavy deep tree"
          (fn []
            (assert.are.equal 10
              (sol.sum-nested {:val 1 :right {:val 2 :right {:val 3 :right {:val 4}}}}))))

        (it "sums a balanced tree of depth 4"
          (fn []
            (let [tree {:val 10
                        :left {:val 5 :left {:val 2} :right {:val 7}}
                        :right {:val 15 :left {:val 12} :right {:val 20}}}]
              (assert.are.equal 71 (sol.sum-nested tree)))))

        (it "returns 0 for tree with zero value"
          (fn []
            (assert.are.equal 0 (sol.sum-nested {:val 0}))))))

    ;; --- parse-command ---
    (describe "parse-command"
      (fn []
        (it "parses command with two numeric args"
          (fn []
            (assert.are.same {:op :move :args [3 4]}
              (sol.parse-command "move 3 4"))))

        (it "parses command with one numeric arg"
          (fn []
            (assert.are.same {:op :rotate :args [90]}
              (sol.parse-command "rotate 90"))))

        (it "parses command with no args"
          (fn []
            (assert.are.same {:op :fire :args []}
              (sol.parse-command "fire"))))

        (it "parses another no-arg command"
          (fn []
            (assert.are.same {:op :jump :args []}
              (sol.parse-command "jump"))))

        (it "parses command with negative numeric args"
          (fn []
            (assert.are.same {:op :shift :args [-5 -3]}
              (sol.parse-command "shift -5 -3"))))

        (it "returns nil for empty string"
          (fn []
            (assert.is_nil (sol.parse-command ""))))

        (it "returns nil for unknown command with only whitespace"
          (fn []
            (assert.is_nil (sol.parse-command "   "))))

        (it "returns nil for malformed input (non-numeric arg after op)"
          (fn []
            (assert.is_nil (sol.parse-command "bad 1 two"))))

        (it "accepts a single token as operation with no args"
          (fn []
            (assert.are.same {:op "42" :args []}
              (sol.parse-command "42"))))

        (it "args contain actual numbers not strings"
          (fn []
            (let [r (sol.parse-command "run 10 20")]
              (assert.are.equal :number (type (. r :args 1)))
              (assert.are.equal :number (type (. r :args 2))))))

        (it "handles command with many numeric args"
          (fn []
            (assert.are.same {:op :poly :args [1 2 3 4 5]}
              (sol.parse-command "poly 1 2 3 4 5"))))))))
