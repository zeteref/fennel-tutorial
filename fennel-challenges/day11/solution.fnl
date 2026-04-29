;; Day 11 — Directed Graph
;;
;; Build a mutable directed graph using metatables for a clean API.
;; Graph is backed by an adjacency list.
;;
;; Methods (colon syntax):
;;   (g:add-node)           → node-id (auto-incrementing, starting from 0)
;;   (g:add-edge from to)   → raises error if either node not found
;;   (g:neighbors id)       → sequence of node ids (outgoing edges), or error
;;   (g:has-cycle?)         → true/false
;;   (g:topo-sort)          → sequence in topological order, or nil if cycle
;;   (g:node-count)         → number of nodes
;;   (g:edge-count)         → number of edges
;;   (g:has-node? id)       → true/false

(local Graph {})
(fn Graph.new []
  ;; Return a new empty Graph instance
  {})

{: Graph}
