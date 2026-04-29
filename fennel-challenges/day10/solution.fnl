;; Day 10 — Advanced metatables
;;
;; Metatables can define operator behavior via special keys:
;;   __add (a + b), __sub (a - b), __eq (a == b),
;;   __tostring (tostring), __len (#), __call (call as function).
;;
;; Today: build a 2D vector type with operators, and a
;; "default table" that returns a configurable fallback value
;; for missing keys (like Python's defaultdict, but lighter).

;; --- Vec2 ---
;; Constructor: (Vec2.new x y) returns a Vec2 table with:
;;   (vec.x), (vec.y) — accessor fields
;;   __add:    (+ v1 v2) → new Vec2
;;   __sub:    (- v1 v2) → new Vec2
;;   __eq:     (= v1 v2) → true if both components equal
;;   __tostring: (tostring v) → "Vec2(x, y)"
;;   (vec:len) — Euclidean length (sqrt(x² + y²))
;;   (vec:unit) — normalized Vec2 (length=1), or nil for zero vector

(local Vec2 {})
(fn Vec2.new [x y]
  {: x : y})

;; --- DefaultTable ---
;; (DefaultTable.new default-val) returns a table that, when a missing key
;; is accessed, returns default-val instead of nil.
;;   (local t (DefaultTable.new 0))
;;   (set t.a 5)
;;   t.a         → 5
;;   t.b         → 0   (missing key returns default)
;;   t.c         → 0
;; Setting a key to nil should still make it return default-val.
;; Keys that have been explicitly set should return their actual value.
;; Use __index metatable.

(local DefaultTable {})
(fn DefaultTable.new [default-val]
  {})

{: Vec2 : DefaultTable}
