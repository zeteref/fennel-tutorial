;; Day 8 — Lua interop: csv-parser
;;
;; Parse CSV text into a sequence of records keyed by header names.
;; You may ONLY use Lua's standard library (string.gmatch, table.*, etc.).
;; No external libraries. No Fennel macros beyond basic syntax.
;;
;; CSV format:
;;   - First line is the header row (comma-separated field names).
;;   - Each subsequent line is a data row with the same number of fields.
;;   - Empty lines are skipped and do NOT count toward line numbers in errors.
;;   - Values are returned as strings (no type coercion).
;;
;; Errors to detect (raise an error STRING, not a table):
;;   - Empty input:          "empty"
;;   - Duplicate header:     "duplicate: <field>"
;;   - Wrong field count:    "field count: expected N at line L, got M"

(fn parse-csv [input]
  ;; Returns a sequence (table with integer keys) where each element is
  ;; a table keyed by header names:
  ;;   (parse-csv "name,age\nAlice,30\nBob,25")
  ;;   → [{:name "Alice" :age "30"} {:name "Bob" :age "25"}]
  [])

{: parse-csv}
