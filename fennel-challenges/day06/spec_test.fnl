(local sol (require :solution))

(describe "Day 6 — Coroutines: producer / consumer"
  (fn []

    ;; --- range-producer ---
    (describe "range-producer"
      (fn []
        (it "yields values from from to to inclusive"
          (fn []
            (let [co (sol.range-producer 1 5)]
              (assert.are.same [1 2 3 4 5] (sol.take co 5)))))

        (it "can be partially consumed with take"
          (fn []
            (let [co (sol.range-producer 1 5)]
              (assert.are.same [1 2 3] (sol.take co 3)))))

        (it "handles single-element range"
          (fn []
            (let [co (sol.range-producer 3 3)]
              (assert.are.same [3] (sol.take co 1)))))

        (it "does not error when resumed after exhaustion"
          (fn []
            (let [co (sol.range-producer 1 2)]
              (sol.take co 2)  ; exhaust
              (assert.are.same [] (sol.take co 1)))))  ; resume beyond — safe

        (it "coroutine is suspended after partial consumption"
          (fn []
            (let [co (sol.range-producer 1 3)]
              (sol.take co 1)
              (assert.are.equal "suspended" (coroutine.status co)))))

        (it "from > to yields nothing"
          (fn []
            (let [co (sol.range-producer 5 1)]
              (assert.are.same [] (sol.take co 5)))))))

    ;; --- take ---
    (describe "take"
      (fn []
        (it "returns empty sequence for n = 0"
          (fn []
            (let [co (sol.range-producer 1 10)]
              (assert.are.same [] (sol.take co 0)))))

        (it "returns all available when n exceeds available"
          (fn []
            (let [co (sol.range-producer 1 3)]
              (assert.are.same [1 2 3] (sol.take co 100)))))

        (it "does not error on exhausted coroutine"
          (fn []
            (let [co (sol.range-producer 1 2)]
              (sol.take co 2)   ; exhaust
              (sol.take co 5)   ; safe
              (assert.is_true true))))))

    ;; --- coroutine-map ---
    (describe "coroutine-map"
      (fn []
        (it "applies function to each yielded value"
          (fn []
            (let [co (sol.coroutine-map (sol.range-producer 1 4) #(* $ $))]
              (assert.are.same [1 4 9 16] (sol.take co 4)))))

        (it "maps tostring over range"
          (fn []
            (let [co (sol.coroutine-map (sol.range-producer 1 3) tostring)]
              (assert.are.same ["1" "2" "3"] (sol.take co 3)))))

        (it "handles partial consumption of mapped coroutine"
          (fn []
            (let [co (sol.coroutine-map (sol.range-producer 1 10) #(* $ 2))]
              (assert.are.same [2 4 6] (sol.take co 3)))))

        (it "does not error when underlying producer is exhausted"
          (fn []
            (let [co (sol.coroutine-map (sol.range-producer 1 2) #(* $ $))]
              (sol.take co 2)   ; exhaust
              (assert.are.same [] (sol.take co 1)))))

        (it "empty producer → no yields"
          (fn []
            (let [co (sol.coroutine-map (sol.range-producer 5 1) #(* $ $))]
              (assert.are.same [] (sol.take co 5)))))))

    ;; --- coroutine-filter ---
    (describe "coroutine-filter"
      (fn []
        (it "yields only values satisfying predicate"
          (fn []
            (let [co (sol.coroutine-filter (sol.range-producer 1 10)
                                           #(= (% $ 2) 0))]
              (assert.are.same [2 4 6 8 10] (sol.take co 5)))))

        (it "yields nothing when no values pass the predicate"
          (fn []
            (let [co (sol.coroutine-filter (sol.range-producer 1 5)
                                           #(> $ 100))]
              (assert.are.same [] (sol.take co 5)))))

        (it "yields all values when predicate always true"
          (fn []
            (let [co (sol.coroutine-filter (sol.range-producer 1 5)
                                           #true)]
              (assert.are.same [1 2 3 4 5] (sol.take co 5)))))

        (it "skips non-matching values and continues to next"
          (fn []
            (let [co (sol.coroutine-filter (sol.range-producer 1 6)
                                           #(> $ 3))]
              (assert.are.same [4 5 6] (sol.take co 3)))))

        (it "does not error on exhausted producer"
          (fn []
            (let [co (sol.coroutine-filter (sol.range-producer 1 2) #true)]
              (sol.take co 2)
              (assert.are.same [] (sol.take co 1)))))

        (it "can chain map and filter"
          (fn []
            (let [producer (sol.range-producer 1 10)
                  filtered (sol.coroutine-filter producer #(= (% $ 2) 0))
                  mapped (sol.coroutine-map filtered #(* $ $))]
              (assert.are.same [4 16 36 64 100] (sol.take mapped 5)))))))))
