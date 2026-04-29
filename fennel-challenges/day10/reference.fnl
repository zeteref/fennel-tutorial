;; Day 10 — Advanced metatables
;; Reference implementation
;;
;; Vec2: Uses setmetatable with __add, __sub, __eq, __tostring, and __index
;;   for methods. The operators create new Vec2 instances (immutable pattern).
;;   len and unit are methods accessed via the __index chain.
;;
;; DefaultTable: Uses __index metatable. When a key lookup fails in the
;;   actual table, __index is called. We set __index to a function that
;;   returns the default value. Setting a key to nil removes it from the
;;   table, so the next access falls through to __index again.

(local Vec2 {})

(local Vec2Mt
  {:__add (fn [a b]
            (Vec2.new (+ a.x b.x) (+ a.y b.y)))
   :__sub (fn [a b]
            (Vec2.new (- a.x b.x) (- a.y b.y)))
   :__eq (fn [a b]
           (and (= a.x b.x) (= a.y b.y)))
   :__tostring (fn [v]
                 (.. "Vec2(" v.x ", " v.y ")"))
   :__index {:len (fn [self]
                    (math.sqrt (+ (* self.x self.x) (* self.y self.y))))
             :unit (fn [self]
                     (let [l (self:len)]
                       (if (= l 0) nil
                         (Vec2.new (/ self.x l) (/ self.y l)))))}})

(fn Vec2.new [x y]
  (let [v {: x : y}]
    (setmetatable v Vec2Mt)
    v))

(local DefaultTable {})

(fn DefaultTable.new [default-val]
  (let [t {}
        mt {:__index (fn [_ _key] default-val)}]
    (setmetatable t mt)
    t))

{: Vec2 : DefaultTable}
