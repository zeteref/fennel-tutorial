;; Day 5 — Metatables: Stack and Queue
;; Reference implementation
;;
;; Stack: Uses a plain table as the backing store (array). The __index
;;   metatable links method calls (colon syntax) to the function table.
;;   Methods: push (table.insert), pop (table.remove from end for LIFO),
;;   peek (access last element), len (#), empty? (check length = 0).
;;
;; Queue: Uses head/tail indices to achieve O(1) enqueue and dequeue
;;   without shifting elements. An internal array grows as needed.
;;   Methods: enqueue, dequeue, peek, len, empty?.

(local Stack {})
(fn Stack.new []
  (let [self []]
    (setmetatable self {:__index Stack})
    self))
(fn Stack.push [self val]
  (table.insert self val))
(fn Stack.pop [self]
  (table.remove self))
(fn Stack.peek [self]
  (. self (length self)))
(fn Stack.len [self]
  (length self))
(fn Stack.empty? [self]
  (= (length self) 0))

(local Queue {})
(fn Queue.new []
  (let [self {:_head 1 :_tail 1 :_items {}}]
    (setmetatable self {:__index Queue})
    self))
(fn Queue.enqueue [self val]
  (tset self._items self._tail val)
  (set self._tail (+ self._tail 1)))
(fn Queue.dequeue [self]
  (when (< self._head self._tail)
    (let [val (. self._items self._head)]
      (tset self._items self._head nil)
      (set self._head (+ self._head 1))
      val)))
(fn Queue.peek [self]
  (when (< self._head self._tail)
    (. self._items self._head)))
(fn Queue.len [self]
  (- self._tail self._head))
(fn Queue.empty? [self]
  (= self._head self._tail))

{: Stack : Queue}
