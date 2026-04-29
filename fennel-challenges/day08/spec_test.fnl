(local sol (require :solution))

(describe "Day 8 — Lua interop: csv-parser"
  (fn []

    (it "raises error matching 'empty' for empty string"
      (fn []
        (let [(ok err) (pcall sol.parse-csv "")]
          (assert.is_false ok)
          (assert.matches "empty" err))))

    (it "raises error matching 'empty' for whitespace-only input"
      (fn []
        (let [(ok err) (pcall sol.parse-csv "   \n  \n  ")]
          (assert.is_false ok)
          (assert.matches "empty" err))))

    (it "header-only returns empty sequence"
      (fn []
        (assert.are.same [] (sol.parse-csv "name,age,city"))))

    (it "raises error for duplicate header"
      (fn []
        (let [(ok err) (pcall sol.parse-csv "name,age,name\nAlice,30,NY")]
          (assert.is_false ok)
          (assert.matches "duplicate" err))))

    (it "includes the duplicate field name in error"
      (fn []
        (let [(ok err) (pcall sol.parse-csv "a,b,c,b\n1,2,3,4")]
          (assert.is_false ok)
          (assert.matches "b" err))))

    (it "parses a single data row correctly"
      (fn []
        (let [rows (sol.parse-csv "name,age\nAlice,30")]
          (assert.are.equal 1 (length rows))
          (assert.are.equal "Alice" (. (. rows 1) :name))
          (assert.are.equal "30" (. (. rows 1) :age)))))

    (it "parses multiple data rows correctly"
      (fn []
        (let [rows (sol.parse-csv "name,age\nAlice,30\nBob,25\nCarol,28")]
          (assert.are.equal 3 (length rows))
          (assert.are.equal "Alice" (. (. rows 1) :name))
          (assert.are.equal "30"    (. (. rows 1) :age))
          (assert.are.equal "Bob"   (. (. rows 2) :name))
          (assert.are.equal "25"    (. (. rows 2) :age))
          (assert.are.equal "Carol" (. (. rows 3) :name))
          (assert.are.equal "28"    (. (. rows 3) :age)))))

    (it "values are strings, not numbers"
      (fn []
        (let [rows (sol.parse-csv "x\n42")]
          (assert.are.equal :string (type (. (. rows 1) :x))))))

    (it "preserves empty field values"
      (fn []
        (let [rows (sol.parse-csv "a,b,c\n1,,3")]
          (assert.are.equal "" (. (. rows 1) :b)))))

    (it "raises error for row with wrong field count"
      (fn []
        (let [(ok err) (pcall sol.parse-csv "name,age\nAlice,30,extra")]
          (assert.is_false ok)
          (assert.matches "field count" err))))

    (it "includes line number in field-count error"
      (fn []
        (let [(ok err) (pcall sol.parse-csv "a,b\n1,2\n3,4,5")]
          (assert.is_false ok)
          (assert.matches "line 2" err))))

    (it "empty lines are skipped and do not affect line numbers"
      (fn []
        (let [(ok err) (pcall sol.parse-csv "a,b\n\n1,2,3")]
          (assert.is_false ok)
          (assert.matches "line 1" err))))  ; first data line, empty skipped

    (it "error line number accounts for multiple empty lines"
      (fn []
        (let [(ok err) (pcall sol.parse-csv "a,b\n\n\n1")]
          (assert.is_false ok)
          (assert.matches "line 1" err))))  ; first data line, all empties skipped

    (it "handles fields with spaces in header names"
      (fn []
        (let [rows (sol.parse-csv "first name,last name\nJohn,Doe")]
          (assert.are.equal "John" (. (. rows 1) "first name"))
          (assert.are.equal "Doe"  (. (. rows 1) "last name")))))

    (it "parses single-column CSV"
      (fn []
        (let [rows (sol.parse-csv "value\n10\n20\n30")]
          (assert.are.equal 3 (length rows))
          (assert.are.equal "10" (. (. rows 1) :value))
          (assert.are.equal "20" (. (. rows 2) :value))
          (assert.are.equal "30" (. (. rows 3) :value)))))

    (it "raises error for row with too few fields"
      (fn []
        (let [(ok err) (pcall sol.parse-csv "a,b,c\n1,2")]
          (assert.is_false ok)
          (assert.matches "field count" err))))))
