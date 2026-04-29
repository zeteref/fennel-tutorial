;; Day 4 — Higher-order functions
;; Reference implementation
;;
;; my-partial: Captures the pre-supplied args in a closure. When the returned
;;   function is called, it concatenates closure args with runtime args and
;;   passes them all to f via table.unpack.
;;
;; memoize: Uses a table as a cache. The cache key is built by stringifying
;;   all arguments with a null-byte separator to prevent collisions
;;   (e.g. "12"+"3" vs "1"+"23").
;;
;; juxt: Captures the list of functions in a closure. The returned function
;;   calls each fn, collects results, and returns them as multiple values
;;   via table.unpack.

(fn my-partial [f ...]
  (let [partial-args [...]]
    (fn [...]
      (let [runtime-args [...]]
        (var full-args [])
        (each [_ a (ipairs partial-args)]
          (table.insert full-args a))
        (each [_ a (ipairs runtime-args)]
          (table.insert full-args a))
        (f (table.unpack full-args))))))

(fn memoize [f]
  (let [cache {}]
    (fn [...]
      (let [args [...]]
        (var key-parts [])
        (each [_ a (ipairs args)]
          (table.insert key-parts (tostring a)))
        (let [key (table.concat key-parts "\0")]
          (match (. cache key)
            cached cached
            _ (let [result (f (table.unpack args))]
                (tset cache key result)
                result)))))))

(fn juxt [& fns]
  (fn [...]
    (let [args [...]
          results []]
      (each [_ f (ipairs fns)]
        (table.insert results (f (table.unpack args))))
      (table.unpack results))))

{: my-partial : memoize : juxt}
