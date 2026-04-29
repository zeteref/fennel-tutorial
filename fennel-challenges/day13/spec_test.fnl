(local sol (require :solution))

(describe "Day 13 — Trie (prefix tree)"
  (fn []

    (it "new trie has count 0"
      (fn []
        (let [t (sol.Trie.new)]
          (assert.are.equal 0 (t:count)))))

    (it "contains? returns false on empty trie"
      (fn []
        (let [t (sol.Trie.new)]
          (assert.is_false (t:contains? "hello")))))

    (it "insert then contains? returns true"
      (fn []
        (let [t (sol.Trie.new)]
          (t:insert "hello")
          (assert.is_true (t:contains? "hello")))))

    (it "contains? returns false for prefix that is not a word"
      (fn []
        (let [t (sol.Trie.new)]
          (t:insert "hello")
          (assert.is_false (t:contains? "hel")))))

    (it "contains? returns false for non-inserted word"
      (fn []
        (let [t (sol.Trie.new)]
          (t:insert "cat")
          (assert.is_false (t:contains? "dog")))))

    (it "insert increments count"
      (fn []
        (let [t (sol.Trie.new)]
          (t:insert "a")
          (t:insert "b")
          (t:insert "c")
          (assert.are.equal 3 (t:count)))))

    (it "inserting duplicate word does not increment count"
      (fn []
        (let [t (sol.Trie.new)]
          (t:insert "hello")
          (t:insert "hello")
          (t:insert "hello")
          (assert.are.equal 1 (t:count)))))

    (it "autocomplete returns empty sequence for unknown prefix"
      (fn []
        (let [t (sol.Trie.new)]
          (t:insert "hello")
          (assert.are.same [] (t:autocomplete "xyz")))))

    (it "autocomplete returns empty sequence for empty trie"
      (fn []
        (let [t (sol.Trie.new)]
          (assert.are.same [] (t:autocomplete "a")))))

    (it "autocomplete returns matching words sorted alphabetically"
      (fn []
        (let [t (sol.Trie.new)]
          (t:insert "hello")
          (t:insert "help")
          (t:insert "helm")
          (t:insert "held")
          (t:insert "heap")
          (assert.are.same ["heap" "held" "hello" "helm" "help"]
            (t:autocomplete "he")))))

    (it "autocomplete returns all words for empty prefix"
      (fn []
        (let [t (sol.Trie.new)]
          (t:insert "banana")
          (t:insert "apple")
          (t:insert "cherry")
          (assert.are.same ["apple" "banana" "cherry"]
            (t:autocomplete "")))))

    (it "autocomplete returns exact match and longer words"
      (fn []
        (let [t (sol.Trie.new)]
          (t:insert "car")
          (t:insert "card")
          (t:insert "care")
          (t:insert "carbon")
          (assert.are.same ["car" "carbon" "card" "care"]
            (t:autocomplete "car")))))

    (it "autocomplete returns single match when only one word matches"
      (fn []
        (let [t (sol.Trie.new)]
          (t:insert "hello")
          (t:insert "help")
          (assert.are.same ["help"] (t:autocomplete "help")))))

    (it "remove deletes an existing word"
      (fn []
        (let [t (sol.Trie.new)]
          (t:insert "hello")
          (t:insert "world")
          (t:remove "hello")
          (assert.is_false (t:contains? "hello"))
          (assert.is_true (t:contains? "world")))))

    (it "remove decrements count for existing word"
      (fn []
        (let [t (sol.Trie.new)]
          (t:insert "a")
          (t:insert "b")
          (t:remove "a")
          (assert.are.equal 1 (t:count)))))

    (it "remove on nonexistent word does not error"
      (fn []
        (let [t (sol.Trie.new)]
          (t:insert "hello")
          (t:remove "world")  ; not present
          (assert.is_true (t:contains? "hello")))))

    (it "remove of prefix word keeps longer word intact"
      (fn []
        (let [t (sol.Trie.new)]
          (t:insert "car")
          (t:insert "card")
          (t:remove "car")
          (assert.is_false (t:contains? "car"))
          (assert.is_true (t:contains? "card"))
          (assert.are.same ["card"] (t:autocomplete "car")))))

    (it "remove of longer word keeps prefix word intact"
      (fn []
        (let [t (sol.Trie.new)]
          (t:insert "car")
          (t:insert "card")
          (t:remove "card")
          (assert.is_true (t:contains? "car"))
          (assert.is_false (t:contains? "card")))))

    (it "handles single-character words"
      (fn []
        (let [t (sol.Trie.new)]
          (t:insert "a")
          (assert.is_true (t:contains? "a"))
          (assert.are.same ["a"] (t:autocomplete "a"))
          (t:remove "a")
          (assert.is_false (t:contains? "a"))
          (assert.are.equal 0 (t:count)))))))
