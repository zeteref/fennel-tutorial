;; Day 7 — BST (Binary Search Tree)
;;
;; Implement a purely functional (immutable) binary search tree.
;; Trees are plain tables: nil (empty) or {:val v :left t :right t}.
;; Every operation returns a NEW tree — never mutates the input.
;;
;; All functions are in a `bst` table (no metatables — just a module of
;; plain functions). Every call is `(bst/insert tree val)`, never method syntax.

(local bst {})

(fn bst/insert [tree val]
  ;; Insert val into tree, returning a new tree. If val is already present,
  ;; return the tree unchanged (no duplicates). Never mutate the original.
  ;; (let [t1 (bst/insert nil 5)
  ;;       t2 (bst/insert t1 3)]
  ;;   (assert.is_false (bst/contains? t1 3)))  ; t1 unchanged!
  tree)

(fn bst/contains? [tree val]
  ;; Return true if val is in the tree, false otherwise.
  false)

(fn bst/to-sorted [tree]
  ;; Return a sequence of all values in ascending order (in-order traversal).
  [])

(fn bst/min [tree]
  ;; Return the minimum value in the tree, or nil if empty.
  nil)

(fn bst/max [tree]
  ;; Return the maximum value in the tree, or nil if empty.
  nil)

(fn bst/height [tree]
  ;; Return the height of the tree (number of nodes on the longest
  ;; root-to-leaf path). Empty tree has height 0; single node has height 1.
  0)

{: bst/insert : bst/contains? : bst/to-sorted : bst/min : bst/max : bst/height}
