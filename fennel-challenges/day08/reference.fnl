;; Day 8 — Lua interop: csv-parser
;; Reference implementation
;;
;; Uses only Lua standard library functions.

(fn split [s sep]
  "Split string s by separator sep, preserving empty fields."
  (let [result []
        len (length s)]
    (var current "")
    (for [i 1 len]
      (let [c (string.sub s i i)]
        (if (= c sep)
            (do
              (table.insert result current)
              (set current ""))
            (set current (.. current c)))))
    (table.insert result current)
    result))

(fn trim [s]
  (string.gsub (string.gsub s "^%s+" "") "%s+$" ""))

(fn parse-csv [input]
  ;; Collect non-empty lines
  (let [lines []]
    (var current-line "")
    (for [i 1 (length input)]
      (let [c (string.sub input i i)]
        (if (= c "\n")
            (do
              (when (not= (trim current-line) "")
                (table.insert lines current-line))
              (set current-line ""))
            (set current-line (.. current-line c)))))
    ;; Last line (if not empty)
    (when (not= (trim current-line) "")
      (table.insert lines current-line))

    (when (= (length lines) 0)
      (error "empty"))

    ;; Parse header (first non-empty line)
    (let [headers (split (. lines 1) ",")]
      ;; Check for duplicate headers
      (let [seen {}]
        (each [_ h (ipairs headers)]
          (when (. seen h)
            (error (.. "duplicate: " h)))
          (tset seen h true)))

      ;; Parse data rows
      (let [rows []]
        (for [i 2 (length lines)]
          (let [fields (split (. lines i) ",")]
            (when (not= (length fields) (length headers))
              (error (.. "field count: expected " (length headers)
                         " at line " (- i 1) ", got " (length fields))))
            (let [row {}]
              (each [j field (ipairs fields)]
                (tset row (. headers j) field))
              (table.insert rows row))))
        rows))))

{: parse-csv}
