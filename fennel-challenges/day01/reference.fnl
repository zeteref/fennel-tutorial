;; Day 1 — word-frequency
;; Reference implementation
;;
;; Approach: Use string.gmatch to iterate over words (Lua pattern %w+ matches
;; word characters), build a frequency table, then use icollect + table.sort
;; to produce the sorted output sequence.

(fn word-frequency [text]
  (let [freq {}
        pattern "%w+"]
    ;; Count frequencies using Lua's string.gmatch
    (each [word (string.gmatch (text:lower) pattern)]
      (when (>= (length word) 2)
        (tset freq word (+ (or (. freq word) 0) 1))))
    ;; Collect into sequence of [word count] pairs
    (let [result (icollect [word count (pairs freq)]
                   [word count])]
      ;; Sort: descending by count, ascending by word for ties
      (table.sort result (fn [a b]
                           (if (~= (. a 2) (. b 2))
                             (> (. a 2) (. b 2))
                             (< (. a 1) (. b 1)))))
      result)))

{: word-frequency}
