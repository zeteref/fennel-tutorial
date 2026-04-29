(local sol (require :solution))

(describe "Day 2 — icollect / accumulate pipeline"
  (fn []

    ;; --- square-evens ---
    (describe "square-evens"
      (fn []
        (it "returns empty sequence for empty input"
          (fn []
            (assert.are.same [] (sol.square-evens []))))

        (it "keeps only even numbers and squares them"
          (fn []
            (assert.are.same [4 16] (sol.square-evens [1 2 3 4 5]))))

        (it "returns empty sequence when all elements are odd"
          (fn []
            (assert.are.same [] (sol.square-evens [1 3 5 7 9]))))

        (it "squares every element when all are even"
          (fn []
            (assert.are.same [4 16 36 64] (sol.square-evens [2 4 6 8]))))

        (it "handles single even element"
          (fn []
            (assert.are.same [4] (sol.square-evens [2]))))

        (it "handles single odd element"
          (fn []
            (assert.are.same [] (sol.square-evens [3]))))

        (it "handles negative even numbers"
          (fn []
            (assert.are.same [4 16] (sol.square-evens [-2 -4]))))

        (it "handles zero (even)"
          (fn []
            (assert.are.same [0] (sol.square-evens [0]))))))

    ;; --- running-sum ---
    (describe "running-sum"
      (fn []
        (it "returns empty sequence for empty input"
          (fn []
            (assert.are.same [] (sol.running-sum []))))

        (it "returns [x] for single-element input"
          (fn []
            (assert.are.same [5] (sol.running-sum [5]))))

        (it "computes prefix sums correctly"
          (fn []
            (assert.are.same [1 3 6 10] (sol.running-sum [1 2 3 4]))))

        (it "handles negative numbers in running sum"
          (fn []
            (assert.are.same [1 -1 3 3] (sol.running-sum [1 -2 4 0]))))

        (it "handles zeros"
          (fn []
            (assert.are.same [0 0 0] (sol.running-sum [0 0 0]))))

        (it "prefix for [1 10 100 1000] is [1 11 111 1111]"
          (fn []
            (assert.are.same [1 11 111 1111] (sol.running-sum [1 10 100 1000]))))))

    ;; --- flat-map ---
    (describe "flat-map"
      (fn []
        (it "returns empty sequence for empty input"
          (fn []
            (assert.are.same [] (sol.flat-map (fn [x] [x x]) []))))

        (it "flattens one level of nesting"
          (fn []
            (assert.are.same [1 1 2 4 3 9]
              (sol.flat-map (fn [x] [x (* x x)]) [1 2 3]))))

        (it "f returning empty table effectively filters out element"
          (fn []
            (assert.are.same [2 4]
              (sol.flat-map (fn [x] (if (= (% x 2) 0) [x] [])) [1 2 3 4]))))

        (it "works when f returns a single-element sequence"
          (fn []
            (assert.are.same [1 2 3]
              (sol.flat-map (fn [x] [x]) [1 2 3]))))

        (it "handles identity-like mapping"
          (fn []
            (assert.are.same [10 20 30]
              (sol.flat-map (fn [x] [x]) [10 20 30]))))

        (it "handles function returning multiple elements per input"
          (fn []
            (assert.are.same [:a 1 :bb 2 :ccc 3]
              (sol.flat-map (fn [x] [x (length x)]) [:a :bb :ccc]))))))))
