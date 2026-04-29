;; Day 12 — Lua interop deep dive
;;
;; Today you'll use Lua's standard library functions that have no direct
;; Fennel equivalent. Focus on:
;;   - table.sort (in-place sort with custom comparator)
;;   - pcall / xpcall (protected calls)
;;   - select (variadic argument handling)
;;   - table.concat / string.format (output formatting)

(fn sort-by [xs f]
  ;; Return a NEW sorted sequence (do not mutate xs).
  ;; f is a comparator: (f a b) → true if a should come before b.
  ;; Uses table.sort internally (which sorts in-place).
  ;;   (sort-by [3 1 2] #(< $1 $2)) → [1 2 3]
  [])

(fn map-values [t f]
  ;; Return a NEW table where each value has f applied to it.
  ;; Keys are preserved. Only processes non-sequential entries (use pairs).
  ;;   (map-values {:a 1 :b 2} #(* $ 10)) → {:a 10 :b 20}
  {})

(fn safe-div [a b]
  ;; Return (result nil) on success, or (nil error-msg) on failure.
  ;; Failures include: division by zero (b == 0), or either arg is not a number.
  ;; Use pcall to catch Lua errors from the / operator.
  ;;   (safe-div 10 2) → 5 nil
  ;;   (safe-div 10 0) → nil "division by zero"
  (values nil nil))

(fn format-table [t]
  ;; Return a string representation of a sequence. Elements separated by
  ;; commas and spaces, bounded by brackets. Uses table.concat.
  ;;   (format-table [1 2 3]) → "[1, 2, 3]"
  ;;   (format-table [])     → "[]"
  ;;   (format-table [:a :b]) → "[:a, :b]"
  "")

(fn args-info [...]
  ;; Return a table with information about the variadic arguments:
  ;;   :count  — number of args (use select "#")
  ;;   :first  — first arg (nil if count==0)
  ;;   :rest   — sequence of args after the first (use select)
  ;;   (args-info :a :b :c) → {:count 3 :first :a :rest [:b :c]}
  ;;   (args-info)          → {:count 0 :first nil :rest []}
  {})

{: sort-by : map-values : safe-div : format-table : args-info}
