(import-macros {: when-let : defmemo : pipeline : time} :solution)

(var sq-calls 0)
(defmemo square [x]
  (set sq-calls (+ sq-calls 1))
  (* x x))

(var add-calls 0)
(defmemo slow-add [a b]
  (set add-calls (+ add-calls 1))
  (+ a b))

(defmemo fib [n]
  (if (< n 2) n (+ (fib (- n 1)) (fib (- n 2)))))

(describe "Day 14 — Macros"
  (fn []
    (it "when-let executes body when truthy"
      (fn []
        (var ran false)
        (when-let [x 42] (set ran true))
        (assert.is_true ran)))

    (it "when-let returns nil when falsy"
      (fn []
        (var ran false)
        (let [r (when-let [x nil] (set ran true))]
          (assert.is_nil r)
          (assert.is_false ran))))

    (it "when-let returns last body form"
      (fn []
        (let [r (when-let [x 1] 2 3)]
          (assert.are.equal 3 r))))

    (it "defmemo memoizes"
      (fn []
        (square 5)
        (square 5)
        (square 3)
        (assert.are.equal 2 sq-calls)))

    (it "defmemo memoizes multi-arg"
      (fn []
        (slow-add 1 2)
        (slow-add 1 2)
        (slow-add 3 4)
        (assert.are.equal 2 add-calls)))

    (it "defmemo works with recursion"
      (fn []
        (fib 10)
        (assert.are.equal 55 (fib 10))))

    (it "pipeline threads single fn"
      (fn []
        (assert.are.equal 4 (pipeline 2 (fn [x] (* x 2))))))

    (it "pipeline threads multiple fns"
      (fn []
        (assert.are.equal 24 (pipeline 1 (fn [x] (* x 2))
                                 (fn [x] (* x 3))
                                 (fn [x] (* x 4))))))

    (it "pipeline no fns returns value"
      (fn []
        (assert.are.equal 42 (pipeline 42))))

    (it "time returns expr result"
      (fn []
        (let [r (time 42)]
          (assert.are.equal 42 r))))))
