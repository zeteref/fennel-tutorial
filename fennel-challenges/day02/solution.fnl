;; Day 2 — icollect / accumulate pipeline
;;
;; Fennel provides two powerful sequence-building macros that replace
;; common Clojure patterns:
;;   - icollect  → builds a sequence by collecting results (replaces filter+map)
;;   - accumulate → builds a value by threading state (replaces reduce)
;;
;; Implement these three functions using icollect and/or accumulate.
;; Each function body should be a single icollect or accumulate form.

(fn square-evens [xs]
  ;; Return a sequence of squared values for every even number in xs.
  ;; [1 2 3 4 5] → [4 16]
  ;; Use icollect.
  [])

(fn running-sum [xs]
  ;; Return a sequence where each element at index i is the sum of xs[1..i].
  ;; [1 2 3 4] → [1 3 6 10]
  ;; Use accumulate.
  [])

(fn flat-map [f xs]
  ;; Apply f to each element of xs, then flatten the result by one level.
  ;; f must return a sequence (table with integer keys).
  ;; (flat-map (fn [x] [x (* x x)]) [1 2 3]) → [1 1 2 4 3 9]
  ;; Use icollect.
  [])

{: square-evens : running-sum : flat-map}
