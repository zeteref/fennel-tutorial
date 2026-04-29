(local sol (require :solution))

(describe "Day 12 — Lua interop deep dive"
  (fn []

    ;; --- sort-by ---
    (describe "sort-by"
      (fn []
        (it "sorts ascending with < comparator"
          (fn []
            (assert.are.same [1 2 3 4 5]
              (sol.sort-by [3 1 4 5 2] #(< $1 $2)))))

        (it "sorts descending with > comparator"
          (fn []
            (assert.are.same [5 4 3 2 1]
              (sol.sort-by [1 2 3 4 5] #(> $1 $2)))))

        (it "does not mutate the original sequence"
          (fn []
            (let [original [3 1 2]
                  sorted (sol.sort-by original #(< $1 $2))]
              (assert.are.same [3 1 2] original)
              (assert.are.same [1 2 3] sorted))))

        (it "returns empty sequence for empty input"
          (fn []
            (assert.are.same [] (sol.sort-by [] #(< $1 $2)))))

        (it "returns same sequence for single element"
          (fn []
            (assert.are.same [42] (sol.sort-by [42] #(< $1 $2)))))

        (it "sorts strings alphabetically"
          (fn []
            (assert.are.same [:a :b :c]
              (sol.sort-by [:c :a :b] #(< $1 $2)))))))

    ;; --- map-values ---
    (describe "map-values"
      (fn []
        (it "transforms all values in a table"
          (fn []
            (assert.are.same {:a 10 :b 20}
              (sol.map-values {:a 1 :b 2} #(* $ 10)))))

        (it "returns empty table for empty input"
          (fn []
            (assert.are.same {} (sol.map-values {} #(* $ 2)))))

        (it "does not mutate the original table"
          (fn []
            (let [original {:x 1 :y 2}
                  result (sol.map-values original #(* $ 10))]
              (assert.are.same {:x 1 :y 2} original)
              (assert.are.same {:x 10 :y 20} result))))

        (it "preserves keys of all types"
          (fn []
            (let [t {"key" 1 42 2 true 3}
                  r (sol.map-values t #(* $ 2))]
              (assert.are.equal 2 (. r "key"))
              (assert.are.equal 4 (. r 42))
              (assert.are.equal 6 (. r true)))))

        (it "handles string transformations"
          (fn []
            (assert.are.same {:a "A" :b "B"}
              (sol.map-values {:a "a" :b "b"} string.upper))))))

    ;; --- safe-div ---
    (describe "safe-div"
      (fn []
        (it "returns result and nil on successful division"
          (fn []
            (assert.are.equal 5 (sol.safe-div 10 2))))

        (it "returns nil and error on division by zero"
          (fn []
            (let [(result err) (sol.safe-div 10 0)]
              (assert.is_nil result)
              (assert.matches "division by zero" err))))

        (it "returns nil and error for non-numeric first arg"
          (fn []
            (let [(result err) (sol.safe-div "abc" 2)]
              (assert.is_nil result)
              (assert.matches "number" err))))

        (it "returns nil and error for non-numeric second arg"
          (fn []
            (let [(result err) (sol.safe-div 10 "xyz")]
              (assert.is_nil result)
              (assert.matches "number" err))))

        (it "handles negative numbers"
          (fn []
            (assert.are.equal -2 (sol.safe-div 6 -3))))

        (it "handles zero divided by non-zero"
          (fn []
            (assert.are.equal 0 (sol.safe-div 0 5))))

        (it "returns nil and error for zero divided by zero"
          (fn []
            (let [(result err) (sol.safe-div 0 0)]
              (assert.is_nil result)
              (assert.matches "division by zero" err))))))

    ;; --- format-table ---
    (describe "format-table"
      (fn []
        (it "formats a sequence with brackets and commas"
          (fn []
            (assert.are.equal "[1, 2, 3]" (sol.format-table [1 2 3]))))

        (it "formats empty sequence as []"
          (fn []
            (assert.are.equal "[]" (sol.format-table []))))

        (it "formats single element without comma"
          (fn []
            (assert.are.equal "[42]" (sol.format-table [42]))))

        (it "formats string elements using tostring representation"
          (fn []
            (assert.are.equal "[hello, world]"
              (sol.format-table [:hello :world]))))

        (it "formats mixed types"
          (fn []
            (assert.are.equal "[1, two, 3.0]"
              (sol.format-table [1 :two 3.0]))))))

    ;; --- args-info ---
    (describe "args-info"
      (fn []
        (it "reports correct count"
          (fn []
            (let [info (sol.args-info :a :b :c)]
              (assert.are.equal 3 info.count))))

        (it "reports first argument"
          (fn []
            (let [info (sol.args-info :x :y :z)]
              (assert.are.equal :x info.first))))

        (it "reports rest as a sequence"
          (fn []
            (let [info (sol.args-info :a :b :c :d)]
              (assert.are.same [:b :c :d] info.rest))))

        (it "handles no arguments"
          (fn []
            (let [info (sol.args-info)]
              (assert.are.equal 0 info.count)
              (assert.is_nil info.first)
              (assert.are.same [] info.rest))))

        (it "handles single argument"
          (fn []
            (let [info (sol.args-info :only)]
              (assert.are.equal 1 info.count)
              (assert.are.equal :only info.first)
              (assert.are.same [] info.rest))))

        (it "handles two arguments"
          (fn []
            (let [info (sol.args-info 1 2)]
              (assert.are.equal 1 info.first)
              (assert.are.same [2] info.rest))))))))
