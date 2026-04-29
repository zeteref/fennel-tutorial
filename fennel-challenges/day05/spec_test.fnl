(local sol (require :solution))

(describe "Day 5 — Metatables: Stack and Queue"
  (fn []

    ;; --- Stack ---
    (describe "Stack"
      (fn []
        (it "starts empty"
          (fn []
            (let [s (sol.Stack.new)]
              (assert.is_true (s:empty?))
              (assert.are.equal 0 (s:len)))))

        (it "pop on empty returns nil"
          (fn []
            (let [s (sol.Stack.new)]
              (assert.is_nil (s:pop)))))

        (it "peek on empty returns nil"
          (fn []
            (let [s (sol.Stack.new)]
              (assert.is_nil (s:peek)))))

        (it "push then pop returns same value (LIFO)"
          (fn []
            (let [s (sol.Stack.new)]
              (s:push 42)
              (assert.are.equal 42 (s:pop)))))

        (it "pop returns elements in LIFO order"
          (fn []
            (let [s (sol.Stack.new)]
              (s:push 1)
              (s:push 2)
              (s:push 3)
              (assert.are.equal 3 (s:pop))
              (assert.are.equal 2 (s:pop))
              (assert.are.equal 1 (s:pop)))))

        (it "len reflects push and pop operations"
          (fn []
            (let [s (sol.Stack.new)]
              (assert.are.equal 0 (s:len))
              (s:push :a)
              (assert.are.equal 1 (s:len))
              (s:push :b)
              (assert.are.equal 2 (s:len))
              (s:pop)
              (assert.are.equal 1 (s:len)))))

        (it "empty? reflects push and pop operations"
          (fn []
            (let [s (sol.Stack.new)]
              (assert.is_true (s:empty?))
              (s:push :a)
              (assert.is_false (s:empty?))
              (s:pop)
              (assert.is_true (s:empty?)))))

        (it "peek returns top without removing it"
          (fn []
            (let [s (sol.Stack.new)]
              (s:push 1)
              (s:push 2)
              (assert.are.equal 2 (s:peek))
              (assert.are.equal 2 (s:len))
              (assert.are.equal 2 (s:peek))  ; peek again, still there
              (assert.are.equal 2 (s:len)))))

        (it "can push and pop many elements"
          (fn []
            (let [s (sol.Stack.new)]
              (for [i 1 100]
                (s:push i))
              (assert.are.equal 100 (s:len))
              (for [i 100 1 -1]
                (assert.are.equal i (s:pop)))
              (assert.is_true (s:empty?)))))

        (it "can store a stack inside a stack"
          (fn []
            (let [s (sol.Stack.new)]
              (s:push (sol.Stack.new))
              (assert.are.equal 1 (s:len)))))))

    ;; --- Queue ---
    (describe "Queue"
      (fn []
        (it "starts empty"
          (fn []
            (let [q (sol.Queue.new)]
              (assert.is_true (q:empty?))
              (assert.are.equal 0 (q:len)))))

        (it "dequeue on empty returns nil"
          (fn []
            (let [q (sol.Queue.new)]
              (assert.is_nil (q:dequeue)))))

        (it "peek on empty returns nil"
          (fn []
            (let [q (sol.Queue.new)]
              (assert.is_nil (q:peek)))))

        (it "enqueue then dequeue returns same value (FIFO)"
          (fn []
            (let [q (sol.Queue.new)]
              (q:enqueue 42)
              (assert.are.equal 42 (q:dequeue)))))

        (it "dequeue returns elements in FIFO order"
          (fn []
            (let [q (sol.Queue.new)]
              (q:enqueue 1)
              (q:enqueue 2)
              (q:enqueue 3)
              (assert.are.equal 1 (q:dequeue))
              (assert.are.equal 2 (q:dequeue))
              (assert.are.equal 3 (q:dequeue)))))

        (it "len reflects enqueue and dequeue operations"
          (fn []
            (let [q (sol.Queue.new)]
              (assert.are.equal 0 (q:len))
              (q:enqueue :a)
              (assert.are.equal 1 (q:len))
              (q:enqueue :b)
              (assert.are.equal 2 (q:len))
              (q:dequeue)
              (assert.are.equal 1 (q:len))
              (q:dequeue)
              (assert.are.equal 0 (q:len)))))

        (it "empty? reflects enqueue and dequeue"
          (fn []
            (let [q (sol.Queue.new)]
              (assert.is_true (q:empty?))
              (q:enqueue :a)
              (assert.is_false (q:empty?))
              (q:dequeue)
              (assert.is_true (q:empty?)))))

        (it "peek returns front without removing it"
          (fn []
            (let [q (sol.Queue.new)]
              (q:enqueue 1)
              (q:enqueue 2)
              (assert.are.equal 1 (q:peek))
              (assert.are.equal 2 (q:len))
              (assert.are.equal 1 (q:peek))  ; peek again
              (assert.are.equal 2 (q:len)))))

        (it "maintains FIFO through mixed operations"
          (fn []
            (let [q (sol.Queue.new)]
              (q:enqueue 10)
              (q:enqueue 20)
              (assert.are.equal 10 (q:dequeue))
              (q:enqueue 30)
              (assert.are.equal 20 (q:dequeue))
              (assert.are.equal 30 (q:dequeue))
              (assert.is_true (q:empty?)))))

        (it "can enqueue and dequeue many elements"
          (fn []
            (let [q (sol.Queue.new)]
              (for [i 1 100]
                (q:enqueue i))
              (assert.are.equal 100 (q:len))
              (for [i 1 100]
                (assert.are.equal i (q:dequeue)))
              (assert.is_true (q:empty?)))))))))
