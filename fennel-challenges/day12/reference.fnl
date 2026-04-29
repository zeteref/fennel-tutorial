;; Day 12 — Lua interop deep dive
;; Reference implementation

(fn sort-by [xs f]
  (let [result []]
    (each [_ x (ipairs xs)]
      (table.insert result x))
    (table.sort result f)
    result))

(fn map-values [t f]
  (let [result {}]
    (each [k v (pairs t)]
      (tset result k (f v)))
    result))

(fn safe-div [a b]
  (let [(ok result) (pcall (fn []
                             (when (not= (type a) :number)
                               (error "expected number for first argument"))
                             (when (not= (type b) :number)
                               (error "expected number for second argument"))
                             (when (= b 0)
                               (error "division by zero"))
                             (/ a b)))]
    (if ok
      (values result nil)
      (values nil result))))

(fn format-table [t]
  (let [parts []]
    (each [_ v (ipairs t)]
      (table.insert parts (tostring v)))
    (.. "[" (table.concat parts ", ") "]")))

(fn args-info [...]
  (let [args [...]
        count (length args)
        first (. args 1)
        rest []]
    (for [i 2 count]
      (table.insert rest (. args i)))
    {: count : first : rest}))

{: sort-by : map-values : safe-div : format-table : args-info}
