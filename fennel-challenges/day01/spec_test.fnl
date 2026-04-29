(local sol (require :solution))

(describe "Day 1 — word-frequency"
  (fn []
    (it "returns empty sequence for empty string"
      (fn []
        (assert.are.same [] (sol.word-frequency ""))))

    (it "returns empty sequence for string of only delimiters"
      (fn []
        (assert.are.same [] (sol.word-frequency ".,!?;:'\"()-"))))

    (it "returns empty sequence when all words are shorter than 2 characters"
      (fn []
        (assert.are.same [] (sol.word-frequency "I a"))))

    (it "returns single word-count pair for single word input"
      (fn []
        (assert.are.same [["hello" 1]] (sol.word-frequency "hello"))))

    (it "counts words case-insensitively"
      (fn []
        (assert.are.same [["hello" 3]] (sol.word-frequency "Hello HELLO hello"))))

    (it "treats punctuation as word delimiters"
      (fn []
        (let [r (sol.word-frequency "cat,dog")]
          (assert.are.equal 2 (length r))
          (assert.are.same ["cat" 1] (. r 1))
          (assert.are.same ["dog" 1] (. r 2)))))

    (it "treats all listed punctuation characters as delimiters"
      (fn []
        (let [r (sol.word-frequency "one.two!three?four;five:six'seven\"eight(nine)ten-eleven")]
          (assert.are.equal 11 (length r))
          (each [_ w (ipairs r)]
            (assert.are.equal 1 (. w 2))))))

    (it "excludes words shorter than 2 characters"
      (fn []
        (let [r (sol.word-frequency "I am a dog")]
          (assert.are.equal 2 (length r))
          (assert.are.same ["am" 1] (. r 1))
          (assert.are.same ["dog" 1] (. r 2)))))

    (it "handles consecutive delimiters without producing empty words"
      (fn []
        (let [r (sol.word-frequency "hello,,,world")]
          (assert.are.equal 2 (length r))
          (assert.are.same ["hello" 1] (. r 1))
          (assert.are.same ["world" 1] (. r 2)))))

    (it "handles delimiters at start and end of string"
      (fn []
        (let [r (sol.word-frequency "...hello world!!!")]
          (assert.are.equal 2 (length r)))))

    (it "sorts results by frequency descending"
      (fn []
        (let [r (sol.word-frequency "apple apple apple banana banana cherry")]
          (assert.are.same ["apple" 3] (. r 1))
          (assert.are.same ["banana" 2] (. r 2))
          (assert.are.same ["cherry" 1] (. r 3)))))

    (it "breaks ties alphabetically ascending"
      (fn []
        (let [r (sol.word-frequency "zebra apple zebra apple")]
          (assert.are.same ["apple" 2] (. r 1))
          (assert.are.same ["zebra" 2] (. r 2)))))

    (it "produces correct full result for the example text"
      (fn []
        (let [r (sol.word-frequency "the cat sat on the mat, the cat!")]
          (assert.are.same ["the" 3] (. r 1))
          (assert.are.same ["cat" 2] (. r 2))
          (assert.are.equal "mat" (. (. r 3) 1))
          (assert.are.equal "on"  (. (. r 4) 1))
          (assert.are.equal "sat" (. (. r 5) 1)))))

    (it "handles a single very long word"
      (fn []
        (let [r (sol.word-frequency "pneumonoultramicroscopicsilicovolcanoconiosis")]
          (assert.are.equal 1 (length r))
          (assert.are.equal 1 (. (. r 1) 2)))))))
