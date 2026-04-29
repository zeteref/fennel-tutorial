;; Day 3 — Destructuring and match
;;
;; Fennel's `match` macro is a powerful pattern-matching form (unrelated to
;; Lua's `string.match`). It lets you destructure and dispatch in one expression.
;;
;; Fennel supports destructuring in let, fn parameters, and match patterns.
;; Tables use {:key default-value} syntax; sequential tables use [a b & rest].

(fn classify-point [{: x : y}]
  ;; Given a point {:x n :y n}, return a keyword:
  ;;   {:x 0 :y 0}  → :origin
  ;;   {:x 3 :y 0}  → :on-x-axis     (x ≠ 0, y = 0)
  ;;   {:x 0 :y 5}  → :on-y-axis     (x = 0, y ≠ 0)
  ;;   {:x 1 :y 1}  → :quadrant-one   (x > 0, y > 0)
  ;;   {:x -1 :y 1} → :quadrant-two   (x < 0, y > 0)
  ;;   {:x -1 :y -1}→ :quadrant-three (x < 0, y < 0)
  ;;   {:x 1 :y -1} → :quadrant-four  (x > 0, y < 0)
  ;; You MUST use `match` — no if-chains.
  :not-implemented)

(fn sum-nested [tree]
  ;; A binary tree is nil (empty) or {:val v :left l :right r} where v is
  ;; a number and l/r are subtrees. Return the sum of all values.
  ;;   nil                              → 0
  ;;   {:val 5}                         → 5
  ;;   {:val 1 :left {:val 2} :right {:val 3}} → 6
  ;; Use match with table destructuring.
  0)

(fn parse-command [cmd-str]
  ;; Parse a command string into {:op :args} or nil for bad input.
  ;;   "move 3 4"   → {:op :move :args [3 4]}
  ;;   "fire"       → {:op :fire :args []}
  ;;   "rotate 90"  → {:op :rotate :args [90]}
  ;;   "jump"       → {:op :jump :args []}
  ;;   ""           → nil
  ;;   "bad 1 two"  → nil  (non-numeric arg after the op)
  ;; Numbers in :args must be actual numbers, not strings.
  ;; Use match with string patterns and destructuring.
  nil)

{: classify-point : sum-nested : parse-command}
