;; Day 14 — Macros
;; Reference implementation

(fn when-let [[bs bind-expr] & body]
  (let [w `(when ,bs)]
    (each [_ form (ipairs body)]
      (table.insert w form))
    `(let [,bs ,bind-expr] ,w)))

(fn defmemo [name args & body]
  (let [c (gensym :cache)
        f (gensym :f)
        inner (list (sym :fn) args)]
    (each [_ form (ipairs body)]
      (table.insert inner form))
    `(local ,name
       (let [,c {}
             ,f ,inner]
         (fn [...]
           (let [k# (table.concat [...] "\0")
                 v# (. ,c k#)]
             (if v# v#
                 (let [r# (,f ...)]
                   (tset ,c k# r#)
                   r#))))))))

(fn pipeline [val & fns]
  (var result val)
  (each [_ f (ipairs fns)]
    (set result (list f result)))
  result)

(fn time [expr]
  (let [s# (gensym :s)
        r# (gensym :r)
        e# (gensym :e)]
    `(let [,s# (os.clock)
           ,r# ,expr
           ,e# (- (os.clock) ,s#)]
       (print (.. "took " (string.format "%.3f" ,e#) " seconds"))
       ,r#)))

{: when-let : defmemo : pipeline : time}
