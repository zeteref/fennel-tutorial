;; Day 13 — Trie (prefix tree)
;;
;; Implement a trie (prefix tree) for efficient word storage and
;; prefix-based autocomplete. A trie is a tree where each node represents
;; a character and paths from root to a terminal node spell out words.
;;
;; The trie is mutable — insert, remove modify the trie in place.
;; The module exports a single function trie/new that returns a trie table,
;; and methods are called with colon syntax.

;; (local trie (trie/new))
;; (trie:insert "hello")
;; (trie:insert "help")
;; (trie:contains? "hello")  → true
;; (trie:contains? "hel")    → false (hel is prefix but not a word)
;; (trie:autocomplete "hel") → ["hello" "help"]
;; (trie:autocomplete "xyz") → []
;; (trie:remove "help")      → removes "help", "hello" remains
;; (trie:count)              → number of stored words

(local Trie {})
(fn Trie.new []
  ;; Return a new empty trie.
  {})

{: Trie}
