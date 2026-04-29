;; Day 6 — Coroutines: producer / consumer
;;
;; Fennel (via Lua) supports coroutines — cooperative multitasking primitives
;; that can yield and resume. Today you'll build producer-consumer patterns
;; using coroutine.create, coroutine.yield, and coroutine.resume.
;;
;; Key functions:
;;   (coroutine.create f)      → thread
;;   (coroutine.resume thread args...) → ok, value...
;;   (coroutine.yield values...) → yields from within coroutine
;;   (coroutine.status thread) → "suspended" | "running" | "dead"

(fn range-producer [from to]
  ;; Return a coroutine that yields integers from `from` to `to` inclusive.
  ;; After exhaustion, the coroutine returns normally (status becomes "dead").
  ;; (take (range-producer 1 5) 3) → [1 2 3]
  (coroutine.create (fn [] nil)))

(fn take [co n]
  ;; Resume the coroutine `co` up to `n` times. Collect each yielded value
  ;; into a sequence. Return the sequence (possibly shorter than n if the
  ;; coroutine exhausts before n resumes).
  ;; n = 0 → [], n > available → all available, no errors.
  [])

(fn coroutine-map [co f]
  ;; Return a NEW coroutine that, when resumed, resumes `co`, applies `f`
  ;; to each yielded value, and yields the transformed result.
  ;; The new coroutine must forward the producer's exhaustion normally
  ;; (no error, just dead status).
  (coroutine.create (fn [] nil)))

(fn coroutine-filter [co pred]
  ;; Return a NEW coroutine that yields only values from `co` that
  ;; satisfy `pred`. Non-matching values are skipped (the filter resumes
  ;; the producer again internally to get the next value).
  (coroutine.create (fn [] nil)))

{: range-producer : take : coroutine-map : coroutine-filter}
