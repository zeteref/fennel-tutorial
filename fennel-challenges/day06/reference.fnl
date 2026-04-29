;; Day 6 — Coroutines: producer / consumer
;; Reference implementation
;;
;; range-producer: Creates a coroutine that loops from `from` to `to` using
;;   coroutine.yield to emit each value. After the loop, the coroutine
;;   returns normally (status becomes "dead").
;;
;; take: Resumes the coroutine up to `n` times. coroutine.resume returns
;;   (true, value) on success. When the coroutine is dead, it returns
;;   (false, "cannot resume dead coroutine") — we stop collecting then.
;;
;; coroutine-map: Creates a wrapper coroutine that resumes the inner co,
;;   applies f to the yielded value, and yields the result. When inner
;;   exhausts, the wrapper returns normally.
;;
;; coroutine-filter: Creates a wrapper coroutine that resumes the inner co
;;   in a loop, yielding only values that pass pred. Skips non-matching
;;   values by continuing to resume.

(fn range-producer [from to]
  (coroutine.create (fn []
                      (for [i from to]
                        (coroutine.yield i)))))

(fn take [co n]
  (let [results []]
    (for [i 1 n]
      (let [(ok val) (coroutine.resume co)]
        (if (and ok (not= (coroutine.status co) "dead"))
          (table.insert results val)
          (lua "break"))))
    results))

(fn coroutine-map [co f]
  (coroutine.create (fn []
                      (while true
                        (let [(ok val) (coroutine.resume co)]
                          (if ok
                            (coroutine.yield (f val))
                            (lua "break")))))))

(fn coroutine-filter [co pred]
  (coroutine.create (fn []
                      (while true
                        (let [(ok val) (coroutine.resume co)]
                          (if (not ok)
                            (lua "break")
                            (when (pred val)
                              (coroutine.yield val))))))))

{: range-producer : take : coroutine-map : coroutine-filter}
