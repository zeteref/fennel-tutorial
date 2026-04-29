(local sol (require :solution))

(describe "Day 10 — Advanced metatables"
  (fn []

    ;; --- Vec2 ---
    (describe "Vec2"
      (fn []
        (it "has x and y fields"
          (fn []
            (let [v (sol.Vec2.new 3 4)]
              (assert.are.equal 3 v.x)
              (assert.are.equal 4 v.y))))

        (it "supports addition via + operator"
          (fn []
            (let [a (sol.Vec2.new 1 2)
                  b (sol.Vec2.new 3 4)
                  c (+ a b)]
              (assert.are.equal 4 c.x)
              (assert.are.equal 6 c.y))))

        (it "supports subtraction via - operator"
          (fn []
            (let [a (sol.Vec2.new 5 8)
                  b (sol.Vec2.new 2 3)
                  c (- a b)]
              (assert.are.equal 3 c.x)
              (assert.are.equal 5 c.y))))

        (it "supports equality comparison"
          (fn []
            (let [a (sol.Vec2.new 1 2)
                  b (sol.Vec2.new 1 2)
                  c (sol.Vec2.new 3 4)]
              (assert.is_true (= a b))
              (assert.is_false (= a c)))))

        (it "add returns a new Vec2 (does not mutate operands)"
          (fn []
            (let [a (sol.Vec2.new 1 2)
                  b (sol.Vec2.new 3 4)
                  c (+ a b)]
              (assert.are.equal 1 a.x)
              (assert.are.equal 2 a.y)
              (assert.are.equal 3 b.x)
              (assert.are.equal 4 b.y)
              (assert.are.equal 4 c.x))))

        (it "subtract returns a new Vec2 (does not mutate)"
          (fn []
            (let [a (sol.Vec2.new 5 3)
                  b (sol.Vec2.new 2 1)
                  c (- a b)]
              (assert.are.equal 5 a.x)
              (assert.are.equal 2 b.x)
              (assert.are.equal 3 c.x))))

        (it "tostring formats as Vec2(x, y)"
          (fn []
            (let [v (sol.Vec2.new 3 4)]
              (assert.are.equal "Vec2(3, 4)" (tostring v)))))

        (it "tostring works with negative values"
          (fn []
            (let [v (sol.Vec2.new -1 -2)]
              (assert.are.equal "Vec2(-1, -2)" (tostring v)))))

        (it "len method computes Euclidean length"
          (fn []
            (let [v (sol.Vec2.new 3 4)]
              (assert.are.equal 5 (v:len)))))

        (it "len is floating-point accurate"
          (fn []
            (let [v (sol.Vec2.new 1 1)]
              (assert.are.equal (math.sqrt 2) (v:len)))))

        (it "unit method returns normalized vector"
          (fn []
            (let [v (sol.Vec2.new 3 4)
                  u (v:unit)]
              (assert.are.equal (/ 3 5) u.x)
              (assert.are.equal (/ 4 5) u.y)
              (assert.are.equal 1 (u:len)))))

        (it "unit returns nil for zero vector"
          (fn []
            (let [v (sol.Vec2.new 0 0)]
              (assert.is_nil (v:unit)))))

        (it "chaining: (a + b) - c works"
          (fn []
            (let [a (sol.Vec2.new 10 10)
                  b (sol.Vec2.new 3 4)
                  c (sol.Vec2.new 1 2)
                  r (- (+ a b) c)]
              (assert.are.equal 12 r.x)
              (assert.are.equal 12 r.y))))

        (it "equality is component-wise"
          (fn []
            (let [a (sol.Vec2.new 0 0)
                  b (sol.Vec2.new 0 0)
                  c (sol.Vec2.new 0 1)]
              (assert.is_true (= a b))
              (assert.is_false (= a c)))))))

    ;; --- DefaultTable ---
    (describe "DefaultTable"
      (fn []
        (it "returns default value for missing keys"
          (fn []
            (let [t (sol.DefaultTable.new 0)]
              (assert.are.equal 0 t.a)
              (assert.are.equal 0 t.b))))

        (it "returns explicitly set value for existing keys"
          (fn []
            (let [t (sol.DefaultTable.new 0)]
              (set t.a 5)
              (assert.are.equal 5 t.a)
              (assert.are.equal 0 t.b))))

        (it "returns default after key is set to nil"
          (fn []
            (let [t (sol.DefaultTable.new :missing)]
              (set t.a :hello)
              (assert.are.equal :hello t.a)
              (set t.a nil)
              (assert.are.equal :missing t.a))))

        (it "supports numeric default values"
          (fn []
            (let [t (sol.DefaultTable.new 42)]
              (assert.are.equal 42 t.x)
              (set t.y 99)
              (assert.are.equal 99 t.y))))

        (it "supports string default values"
          (fn []
            (let [t (sol.DefaultTable.new "N/A")]
              (assert.are.equal "N/A" t.name))))

        (it "supports nil as default value (effectively normal table)"
          (fn []
            (let [t (sol.DefaultTable.new nil)]
              (assert.is_nil t.anything))))

        (it "multiple instances are independent"
          (fn []
            (let [t1 (sol.DefaultTable.new 0)
                  t2 (sol.DefaultTable.new 100)]
              (assert.are.equal 0 t1.x)
              (assert.are.equal 100 t2.x)
              (set t1.x 5)
              (assert.are.equal 5 t1.x)
              (assert.are.equal 100 t2.x))))

        (it "numeric keys also get default"
          (fn []
            (let [t (sol.DefaultTable.new :none)
                  k 10]
              (assert.are.equal :none (. t k))))

        (it "does not interfere with other table operations"
          (fn []
            (let [t (sol.DefaultTable.new 0)]
              (set t.a 1)
              (set t.b 2)
              (set t.c 3)
              (assert.are.equal 3 (length [t.a t.b t.c]))))))))))
