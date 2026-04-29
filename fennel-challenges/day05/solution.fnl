;; Day 5 — Metatables: Stack and Queue
;;
;; Fennel uses Lua metatables for object-oriented patterns. Today you'll
;; implement two classic data structures using metatables and method syntax.
;;
;; Each structure uses a constructor function (Stack.new / Queue.new) that
;; returns a table with a metatable. Methods are called with colon syntax:
;;   (obj:method args)
;;
;; Stack is LIFO (last-in-first-out); Queue is FIFO (first-in-first-out).

;; --- Stack ---
;;
;; Usage:
;;   (local s (Stack.new))
;;   (s:push 42)       ; push a value
;;   (s:pop)           ; remove and return top, or nil if empty
;;   (s:peek)          ; return top without removing, or nil if empty
;;   (s:len)           ; return number of items
;;   (s:empty?)        ; return true if empty, false otherwise

(local Stack {})
(fn Stack.new []
  ;; TODO: return a new Stack instance
  {})

;; --- Queue ---
;;
;; Usage:
;;   (local q (Queue.new))
;;   (q:enqueue 42)    ; add to back
;;   (q:dequeue)       ; remove and return from front, or nil if empty
;;   (q:peek)          ; return front without removing, or nil if empty
;;   (q:len)           ; return number of items
;;   (q:empty?)        ; return true if empty, false otherwise

(local Queue {})
(fn Queue.new []
  ;; TODO: return a new Queue instance
  {})

{: Stack : Queue}
