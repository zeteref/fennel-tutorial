;; Day 9 — Iterator protocol & custom iterators
;; Reference implementation
;;
;; All iterators use the closure pattern (a single function that returns
;; values or nil when exhausted). This pattern works with Fennel's each/for
;; and allows easy composition (one iterator can consume another by calling it).
;;
;; range-iter: Returns a closure that yields from..to inclusive.
;; take-iter: Wraps another iterator, counts yields, stops at n.
;; enumerate: Wraps ipairs logic in a closure.
;; zip: Walks two sequences in lockstep, stops at shorter length.

(fn range-iter [from to]
  (var i (- from 1))
  (fn []
    (set i (+ i 1))
    (when (<= i to) i)))

(fn take-iter [iter n]
  (var taken 0)
  (fn []
    (when (< taken n)
      (let [val (iter)]
        (when (not= val nil)
          (set taken (+ taken 1))
          val)))))

(fn enumerate [xs]
  (var i 0)
  (fn []
    (set i (+ i 1))
    (when (<= i (length xs))
      (values i (. xs i)))))

(fn zip [xs ys]
  (var i 0)
  (let [len (math.min (length xs) (length ys))]
    (fn []
      (set i (+ i 1))
      (when (<= i len)
        (values (. xs i) (. ys i))))))

{: range-iter : take-iter : enumerate : zip}
