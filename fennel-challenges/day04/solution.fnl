;; Day 4 — Higher-order functions
;;
;; Fennel inherits Lua's first-class functions. Today you'll implement
;; three classic higher-order utilities from scratch — no macros, just functions
;; returning functions. These are foundational for Day 14 (macros).

(fn my-partial [f ...]
  ;; Return a new function that calls f with the supplied arguments
  ;; prepended to whatever arguments the new function receives.
  ;;   (let [add10 (my-partial + 10)] (add10 5))        → 15
  ;;   (let [greet (my-partial .. "Hello, ")] (greet "W")) → "Hello, W"
  ;;   (my-partial f)  should return f unchanged (or equivalent).
  (fn []))

(fn memoize [f]
  ;; Return a memoized version of f. Repeated calls with the same
  ;; arguments must return the cached result without calling f again.
  ;; The cache key should be built from all arguments (support variadic f).
  ;;   (let [mf (memoize expensive-fn)] (mf 5) (mf 5))
  ;; The first call runs f; the second returns the cached value.
  (fn []))

(fn juxt [& fns]
  ;; Return a function that, given arguments, calls each fn in fns
  ;; with those arguments and returns all results as multiple values.
  ;;   (let [f (juxt #(+ $ 1) #(* $ 2))] (f 3))  →  4  6
  ;;   (let [f (juxt)] (f 42))                    →  (no values)
  (fn []))

{: my-partial : memoize : juxt}
