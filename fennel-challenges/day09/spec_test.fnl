(local sol (require :solution))

(describe "Day 9 — Iterator protocol & custom iterators"
  (fn []

    ;; --- range-iter ---
    (describe "range-iter"
      (fn []
        (it "yields integers from from to to inclusive"
          (fn []
            (let [result []]
              (each [i (sol.range-iter 1 5)]
                (table.insert result i))
              (assert.are.same [1 2 3 4 5] result))))

        (it "yields nothing when from > to"
          (fn []
            (let [result []]
              (each [i (sol.range-iter 10 1)]
                (table.insert result i))
              (assert.are.same [] result))))

        (it "yields single value when from == to"
          (fn []
            (let [result []]
              (each [i (sol.range-iter 7 7)]
                (table.insert result i))
              (assert.are.same [7] result))))

        (it "can be called again to produce a fresh iterator"
          (fn []
            (let [result1 []
                  result2 []]
              (each [i (sol.range-iter 1 3)] (table.insert result1 i))
              (each [i (sol.range-iter 1 3)] (table.insert result2 i))
              (assert.are.same result1 result2)
              (assert.are.same [1 2 3] result1))))

        (it "works with large range"
          (fn []
            (var count 0)
            (each [_ (sol.range-iter 1 1000)]
              (set count (+ count 1)))
            (assert.are.equal 1000 count)))))

    ;; --- take-iter ---
    (describe "take-iter"
      (fn []
        (it "limits iteration to n elements"
          (fn []
            (let [result []]
              (each [x (sol.take-iter (sol.range-iter 1 100) 3)]
                (table.insert result x))
              (assert.are.same [1 2 3] result))))

        (it "returns empty when n = 0"
          (fn []
            (let [result []]
              (each [x (sol.take-iter (sol.range-iter 1 10) 0)]
                (table.insert result x))
              (assert.are.same [] result))))

        (it "returns all when n exceeds available elements"
          (fn []
            (let [result []]
              (each [x (sol.take-iter (sol.range-iter 1 3) 100)]
                (table.insert result x))
              (assert.are.same [1 2 3] result))))

        (it "works with empty source iterator"
          (fn []
            (let [result []]
              (each [x (sol.take-iter (sol.range-iter 5 1) 10)]
                (table.insert result x))
              (assert.are.same [] result))))))

    ;; --- enumerate ---
    (describe "enumerate"
      (fn []
        (it "yields (index value) pairs"
          (fn []
            (let [result []]
              (each [i v (sol.enumerate [:a :b :c])]
                (table.insert result [i v]))
              (assert.are.same [[1 :a] [2 :b] [3 :c]] result))))

        (it "yields nothing for empty sequence"
          (fn []
            (let [result []]
              (each [i v (sol.enumerate [])]
                (table.insert result [i v]))
              (assert.are.same [] result))))

        (it "handles single-element sequence"
          (fn []
            (let [result []]
              (each [i v (sol.enumerate [42])]
                (table.insert result [i v]))
              (assert.are.same [[1 42]] result))))

        (it "works with non-numeric values"
          (fn []
            (let [result []]
              (each [i v (sol.enumerate [:x :y :z])]
                (table.insert result [i v]))
              (assert.are.same [[1 :x] [2 :y] [3 :z]] result))))))

    ;; --- zip ---
    (describe "zip"
      (fn []
        (it "pairs elements from two equal-length sequences"
          (fn []
            (let [result []]
              (each [a b (sol.zip [1 2 3] [10 20 30])]
                (table.insert result [a b]))
              (assert.are.same [[1 10] [2 20] [3 30]] result))))

        (it "stops at the shorter sequence (first shorter)"
          (fn []
            (let [result []]
              (each [a b (sol.zip [1 2] [10 20 30])]
                (table.insert result [a b]))
              (assert.are.same [[1 10] [2 20]] result))))

        (it "stops at the shorter sequence (second shorter)"
          (fn []
            (let [result []]
              (each [a b (sol.zip [1 2 3 4] [:a :b])]
                (table.insert result [a b]))
              (assert.are.same [[1 :a] [2 :b]] result))))

        (it "yields nothing when one sequence is empty"
          (fn []
            (let [result []]
              (each [a b (sol.zip [] [1 2 3])]
                (table.insert result [a b]))
              (assert.are.same [] result))))

        (it "yields nothing when both sequences are empty"
          (fn []
            (let [result []]
              (each [a b (sol.zip [] [])]
                (table.insert result [a b]))
              (assert.are.same [] result))))

        (it "works with single-element sequences"
          (fn []
            (let [result []]
              (each [a b (sol.zip [42] [99])]
                (table.insert result [a b]))
              (assert.are.same [[42 99]] result))))))))
