;; Day 9 — Iterator protocol & custom iterators
;;
;; Lua's `for ... in` loop works with the iterator protocol:
;;   (for [a b ...] in iter, state, init
;;     ...)
;;
;; An iterator is a function (state, prev-index) → next-index, value.
;; Fennel makes this more ergonomic — today you'll build custom iterators.

(fn range-iter [from to]
  ;; Return three values (iter-fn, state, init) that can be used in for-in:
  ;;   (for [i (range-iter 1 5)] (print i))  → prints 1 2 3 4 5
  ;; from > to → yields nothing (empty iteration).
  (values (fn []) nil nil))

(fn take-iter [iter n]
  ;; Given an iterator (returned by range-iter, etc.), return a NEW iterator
  ;; that yields at most `n` values.
  ;;   (for [x (take-iter (range-iter 1 100) 3)] (print x)) → prints 1 2 3
  (values (fn []) nil nil))

(fn enumerate [xs]
  ;; Return an iterator that yields (index, value) pairs for a sequential table.
  ;;   (each [i v (enumerate [:a :b :c])] (print i v))
  ;;   → 1 a, 2 b, 3 c
  (values (fn []) nil nil))

(fn zip [xs ys]
  ;; Return an iterator yielding pairs (x, y) from two sequences.
  ;; Stops when the shorter sequence is exhausted.
  ;;   (each [a b (zip [1 2 3] [:a :b :c :d])] ...) → yields 3 pairs
  ;;   (each [a b (zip [1 2] [10 20 30])] ...)     → yields 2 pairs
  (values (fn []) nil nil))

{: range-iter : take-iter : enumerate : zip}
