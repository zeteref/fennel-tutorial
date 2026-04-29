;; Day 2 — icollect / accumulate pipeline
;; Reference implementation
;;
;; square-evens: Uses icollect to filter-and-transform in a single pass.
;;   When the body returns nil (from when with no else), icollect skips the element.
;;
;; running-sum: Uses accumulate with two-element state [running-total, result-seq].
;;   At each step, computes the new total and appends to the sequence.
;;
;; flat-map: Uses accumulate to build a flat sequence incrementally,
;;   appending each sub-result's elements one by one.

(fn square-evens [xs]
  (icollect [_ x (ipairs xs)]
    (when (= (% x 2) 0)
      (* x x))))

(fn running-sum [xs]
  (let [[_ result] (accumulate [[total acc] [0 []] _ x (ipairs xs)]
                     (let [new-total (+ total x)]
                       [new-total (doto acc (table.insert new-total))]))]
    result))

(fn flat-map [f xs]
  (accumulate [acc [] _ x (ipairs xs)]
    (let [sub (f x)]
      (each [_ v (ipairs sub)]
        (table.insert acc v))
      acc)))

{: square-evens : running-sum : flat-map}
