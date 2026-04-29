;; Day 11 — Directed Graph
;; Reference implementation
;;
;; Graph: Mutable adjacency list stored in self._nodes (table of id→{neighbors}).
;;   Methods handle edge case validation (missing node errors).
;;
;; has-cycle?: Uses DFS with coloring (white/gray/black) to detect back edges.
;; topo-sort: Kahn's algorithm using in-degree counts.

(local Graph {})

(fn Graph.new []
  (let [self {:_nodes {} :_next-id 0 :_edge-count 0}]
    (setmetatable self {:__index Graph})
    self))

(fn Graph.add-node [self]
  (let [id self._next-id]
    (tset self._nodes id [])
    (set self._next-id (+ id 1))
    id))

(fn Graph.add-edge [self from to]
  (when (not (. self._nodes from))
    (error (.. "not found: node " from)))
  (when (not (. self._nodes to))
    (error (.. "not found: node " to)))
  (table.insert (. self._nodes from) to)
  (set self._edge-count (+ self._edge-count 1)))

(fn Graph.neighbors [self id]
  (let [node (. self._nodes id)]
    (when (not node)
      (error (.. "not found: node " id)))
    node))

(fn Graph.node-count [self]
  (var count 0)
  (each [_ _ (pairs self._nodes)]
    (set count (+ count 1)))
  count)

(fn Graph.edge-count [self]
  self._edge-count)

(fn Graph.has-node? [self id]
  (not= (. self._nodes id) nil))

(fn Graph.has-cycle? [self]
  (let [color {}]  ; 0=white, 1=gray, 2=black
    (var has-cycle false)
    (fn dfs [node-id]
      (tset color node-id 1)
      (each [_ neighbor (ipairs (. self._nodes node-id))]
        (let [c (. color neighbor)]
          (when (= c 1)
            (set has-cycle true))
          (when (= (or c 0) 0)
            (dfs neighbor))))
      (tset color node-id 2))
    (each [node-id _ (pairs self._nodes)]
      (when (= (or (. color node-id) 0) 0)
        (dfs node-id)))
    has-cycle))

(fn Graph.topo-sort [self]
  (when (self:has-cycle?)
    (lua "return nil"))
  (let [in-degree {}
        result []]
    ;; Initialize in-degrees
    (each [id _ (pairs self._nodes)]
      (tset in-degree id 0))
    (each [_ neighbors (pairs self._nodes)]
      (each [_ neighbor (ipairs neighbors)]
        (tset in-degree neighbor (+ (or (. in-degree neighbor) 0) 1))))
    ;; Kahn's algorithm
    (let [queue []]
      (each [id degree (pairs in-degree)]
        (when (= degree 0)
          (table.insert queue id)))
      (while (> (length queue) 0)
        (let [node (table.remove queue 1)]
          (table.insert result node)
          (each [_ neighbor (ipairs (. self._nodes node))]
            (let [new-degree (- (. in-degree neighbor) 1)]
              (tset in-degree neighbor new-degree)
              (when (= new-degree 0)
                (table.insert queue neighbor)))))))
    result))

{: Graph}
