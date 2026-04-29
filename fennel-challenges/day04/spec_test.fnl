(local sol (require :solution))

(describe "Day 4 — Higher-order functions"
  (fn []

    ;; --- my-partial ---
    (describe "my-partial"
      (fn []
        (it "partially applies a single argument"
          (fn []
            (let [add10 (sol.my-partial #(+ $1 $2) 10)]
              (assert.are.equal 15 (add10 5)))))

        (it "partially applies multiple arguments"
          (fn []
            (let [f (sol.my-partial (fn [a b c] (+ a b c)) 1 2)]
              (assert.are.equal 6 (f 3)))))

        (it "works with string concatenation"
          (fn []
            (let [greet (sol.my-partial #(.. $1 $2) "Hello, ")]
              (assert.are.equal "Hello, World" (greet "World")))))

        (it "returns a function equivalent to f when no partial args given"
          (fn []
            (let [f (sol.my-partial #(* $ 2))]
              (assert.are.equal 10 (f 5))
              (assert.are.equal 20 (f 10)))))

        (it "allows additional arguments beyond partial args"
          (fn []
            (let [f (sol.my-partial print "prefix:")]
              (f "hello" "world"))))

        (it "passes all runtime args to the original function"
          (fn []
            (let [f (sol.my-partial #(+ $1 $2 $3) 1)]
              (assert.are.equal 6 (f 2 3)))))))

    ;; --- memoize ---
    (describe "memoize"
      (fn []
        (it "returns same result as original function"
          (fn []
            (let [mf (sol.memoize #(* $ $))]
              (assert.are.equal 25 (mf 5))
              (assert.are.equal 49 (mf 7)))))

        (it "caches results — does not call original fn on cache hit"
          (fn []
            (var call-count 0)
            (let [f (fn [x]
                      (set call-count (+ call-count 1))
                      (* x x))
                  mf (sol.memoize f)]
              (mf 5)
              (mf 5)
              (mf 5)
              (assert.are.equal 1 call-count))))

        (it "caches separately for different arguments"
          (fn []
            (var call-count 0)
            (let [f (fn [x]
                      (set call-count (+ call-count 1))
                      (* x x))
                  mf (sol.memoize f)]
              (mf 2)
              (mf 3)
              (mf 2)   ; cached
              (mf 3)   ; cached
              (mf 5)
              (assert.are.equal 3 call-count))))

        (it "works with multiple arguments"
          (fn []
            (let [mf (sol.memoize #(+ $1 $2))]
              (assert.are.equal 7 (mf 3 4))
              (assert.are.equal 12 (mf 5 7)))))

        (it "caches multi-arg calls independently"
          (fn []
            (var call-count 0)
            (let [f (fn [a b]
                      (set call-count (+ call-count 1))
                      (+ a b))
                  mf (sol.memoize f)]
              (mf 1 2)
              (mf 1 2)
              (mf 2 1)
              (assert.are.equal 2 call-count))))

        (it "works with string arguments"
          (fn []
            (let [mf (sol.memoize #(.. $ "!"))]
              (assert.are.equal "hi!" (mf "hi"))
              (assert.are.equal "hi!" (mf "hi")))))

        (it "works with nil arguments"
          (fn []
            (var call-count 0)
            (let [f (fn [x] (set call-count (+ call-count 1)) (if x :got :nil))
                  mf (sol.memoize f)]
              (assert.are.equal :nil (mf nil))
              (assert.are.equal :nil (mf nil))
              (assert.are.equal 1 call-count))))

        (it "does not mix up cached values for different arg counts"
          (fn []
            (var call-count 0)
            (let [f (fn [...]
                      (set call-count (+ call-count 1))
                      (length [...]))
                  mf (sol.memoize f)]
              (assert.are.equal 1 (mf 1))
              (assert.are.equal 2 (mf 1 2))
              (assert.are.equal 1 (mf 1))   ; cached
              (assert.are.equal 2 (mf 1 2)) ; cached
              (assert.are.equal 2 call-count))))))

    ;; --- juxt ---
    (describe "juxt"
      (fn []
        (it "returns multiple values from two functions"
          (fn []
            (let [f (sol.juxt #(+ $ 1) #(* $ 2))]
              (assert.are.same [4 6] [(f 3)]))))

        (it "returns multiple values from three functions"
          (fn []
            (let [f (sol.juxt #(+ $ 1) #(* $ 2) #(- $ 1))]
              (assert.are.same [4 6 2] [(f 3)]))))

        (it "returns no values when called with no functions"
          (fn []
            (let [f (sol.juxt)]
              (assert.are.same [] [(f 42)]))))

        (it "works with a single function"
          (fn []
            (let [f (sol.juxt #(* $ $))]
              (assert.are.same [25] [(f 5)]))))

        (it "passes multiple arguments to all functions"
          (fn []
            (let [f (sol.juxt #(+ $1 $2) #(* $1 $2))]
              (assert.are.same [7 12] [(f 3 4)]))))

        (it "works with string functions"
          (fn []
            (let [f (sol.juxt #(string.upper $) #(string.reverse $))]
              (assert.are.same ["HELLO" "olleh"] [(f "hello")]))))

        (it "each function receives the same arguments independently"
          (fn []
            (var side-a nil)
            (var side-b nil)
            (let [f (sol.juxt (fn [x] (set side-a x) x)
                              (fn [x] (set side-b x) x))]
              (f 99)
              (assert.are.equal 99 side-a)
              (assert.are.equal 99 side-b))))))))
