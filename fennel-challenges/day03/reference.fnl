;; Day 3 — Destructuring and match
;; Reference implementation
;;
;; classify-point: Uses match with destructured {:x :y} and guards.
;;   The match form dispatches on [x y] patterns, using `where` clauses
;;   with guard conditions for quadrants.
;;
;; sum-nested: Tree nodes are {:val v :left l :right r} or nil for empty.
;;   Uses match: nil → 0, otherwise accesses fields directly. Missing
;;   :left/:right keys default to nil, which recurses to 0.
;;
;; parse-command: Uses Lua's string.gmatch with %S+ (non-whitespace tokens),
;;   then match on the token list to dispatch by op name and arg count.

(fn classify-point [{: x : y}]
  (match [x y]
    [0 0] :origin
    [x 0] :on-x-axis
    [0 y] :on-y-axis
    (where [x y] (and (> x 0) (> y 0))) :quadrant-one
    (where [x y] (and (< x 0) (> y 0))) :quadrant-two
    (where [x y] (and (< x 0) (< y 0))) :quadrant-three
    (where [x y] (and (> x 0) (< y 0))) :quadrant-four))

(fn sum-nested [tree]
  (match tree
    nil 0
    _ (+ tree.val (sum-nested tree.left) (sum-nested tree.right))))

(fn parse-command [cmd-str]
  (let [tokens (icollect [token (string.gmatch cmd-str "%S+")]
                 token)]
    (match tokens
      [op & args]
      (let [parsed-args (icollect [_ a (ipairs args)]
                          (let [n (tonumber a)]
                            (if n n :bad)))]
        (if (accumulate [ok true _ v (ipairs parsed-args)]
              (and ok (= (type v) :number)))
          {: op :args parsed-args}
          nil))
      _ nil)))

{: classify-point : sum-nested : parse-command}
