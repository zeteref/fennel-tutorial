;; Day 14 — Macros
;;
;; Macros are regular functions that run at compile time. They're imported
;; with `import-macros`:
;;   (import-macros {: my-macro} :my-module)
;;
;; Inside a macro function, you have access to:
;;   list, sym, gensym  — build Fennel forms
;;   `...  (backtick)   — quasiquote templates
;;   ,x                 — unquote x into template
;;
;; Do NOT use (macro ...) form — define plain (fn ...) and export them.
;; The test file imports them as macros via import-macros.

(fn when-let [[bs bind-expr] & body]
  ;; Bind bs to bind-expr. If truthy, execute body and return last form.
  ;; If bind-expr is nil/false, return nil.
  ;; Expands to: (let [bs bind-expr] (when bs body...))
  nil)

(fn defmemo [name args & body]
  ;; Define a memoized function. Cache results by arguments.
  ;; Expands to: (local name (let [cache {} f (fn args body)]
  ;;                            (fn [...] (check cache)...)))
  ;; Use gensym for cache and f names.
  nil)

(fn pipeline [val & fns]
  ;; Thread-first: (pipeline x f g) → (g (f x))
  ;; (pipeline 42) → 42
  val)

(fn time [expr]
  ;; Time and return expr. Print elapsed time with os.clock and
  ;; string.format "%.3f".
  expr)

{: when-let : defmemo : pipeline : time}
