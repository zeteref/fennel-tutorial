;; Day 13 — Trie (prefix tree)
;; Reference implementation
;;
;; Each trie node: {:children {} :terminal? false :count 0}
;; children maps characters to child nodes.
;; terminal? indicates if a word ends at this node.
;; count tracks how many words exist in the subtree rooted here.

(local Trie {})

(fn make-node []
  {:children {} :terminal? false :count 0})

(fn Trie.new []
  (let [self {:root (make-node)}]
    (setmetatable self {:__index Trie})
    self))

(fn Trie.insert [self word]
  (let [root self.root]
    (var node root)
    ;; Traverse/create path
    (each [c (string.gmatch word ".")]
      (when (not (. node.children c))
        (tset node.children c (make-node)))
      (set node (. node.children c)))
    (when (not node.terminal?)
      (set node.terminal? true)
      ;; Increment counts along the path
      (set node root)
      (each [c (string.gmatch word ".")]
        (set node.count (+ node.count 1))
        (set node (. node.children c)))
      (set node.count (+ node.count 1)))))

(fn Trie.contains? [self word]
  (let [root self.root]
    (var node root)
    (var found true)
    (each [c (string.gmatch word ".")]
      (if (. node.children c)
        (set node (. node.children c))
        (set found false)))
    (and found node.terminal?)))

(fn Trie.count [self]
  self.root.count)

(fn collect-words [node prefix]
  (let [result []]
    (fn dfs [n current]
      (when n.terminal?
        (table.insert result current))
      (each [char child (pairs n.children)]
        (dfs child (.. current char))))
    (dfs node prefix)
    (table.sort result)
    result))

(fn Trie.autocomplete [self prefix]
  (let [root self.root]
    (var node root)
    (var found true)
    (each [c (string.gmatch prefix ".")]
      (if (. node.children c)
        (set node (. node.children c))
        (set found false)))
    (if found
      (collect-words node prefix)
      [])))

(fn Trie.remove [self word]
  (when (self:contains? word)
    (let [root self.root]
      (var node root)
      ;; Decrement counts along the path
      (each [c (string.gmatch word ".")]
        (set node.count (- node.count 1))
        (set node (. node.children c)))
      (set node.count (- node.count 1))
      (set node.terminal? false))))

{: Trie}
