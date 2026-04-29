;; Day 7 — BST (Binary Search Tree)
;; Reference implementation
;;
;; All functions operate on tables {:val v :left t :right t} or nil.
;; Every operation is purely functional — returns a new tree, never mutates.
;;
;; Uses match with `nil` and `_` (catch-all) patterns. Within `_`, fields
;; are accessed directly with dot syntax (tree.val, tree.left, etc.).
;;
;; insert: Recursively finds insertion point, creates new leaf node.
;; contains?: Recursive search. nil → false, match val → true.
;; to-sorted: In-order traversal (left, val, right).
;; min / max: Traverse left / right until leaf.
;; height: max of subtree heights + 1, nil → 0.

(fn bst/insert [tree val]
  (match tree
    nil {:val val :left nil :right nil}
    _ (if (< val tree.val)
        {:val tree.val
         :left (bst/insert tree.left val)
         :right tree.right}
        (> val tree.val)
        {:val tree.val
         :left tree.left
         :right (bst/insert tree.right val)}
        tree)))

(fn bst/contains? [tree val]
  (match tree
    nil false
    _ (if (< val tree.val) (bst/contains? tree.left val)
        (> val tree.val) (bst/contains? tree.right val)
        true)))

(fn bst/to-sorted [tree]
  (match tree
    nil []
    _ (let [result []]
        (each [_ x (ipairs (bst/to-sorted tree.left))]
          (table.insert result x))
        (table.insert result tree.val)
        (each [_ x (ipairs (bst/to-sorted tree.right))]
          (table.insert result x))
        result)))

(fn bst/min [tree]
  (match tree
    nil nil
    _ (if tree.left (bst/min tree.left) tree.val)))

(fn bst/max [tree]
  (match tree
    nil nil
    _ (if tree.right (bst/max tree.right) tree.val)))

(fn bst/height [tree]
  (match tree
    nil 0
    _ (+ 1 (math.max (bst/height tree.left) (bst/height tree.right)))))

{: bst/insert : bst/contains? : bst/to-sorted : bst/min : bst/max : bst/height}
