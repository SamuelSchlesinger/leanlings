/- # Do Notation 1: Chaining with Option

  You might associate `do` with IO, but it works with any wrapper type
  supporting chaining (a "monad"), including `Option`. We cover `do` before IO
  to show that the notation is about *sequencing*, not side effects.

  `do` notation lets you chain operations that might fail.
  With `Option`:

    def safeDivide (a b : Nat) : Option Nat :=
      if b == 0 then none else some (a / b)

    def divideAndAdd : Option Nat := do
      let x ← safeDivide 10 2    -- x = 5, or short-circuit to none
      let y ← safeDivide x 1     -- y = 5
      return x + y                -- some 10

  `←` extracts the value from `some`. If any step returns `none`,
  the entire `do` block returns `none`.

  Compare `let x := safeDivide 10 2` with `let x ← safeDivide 10 2`.
  With `:=`, `x` has type `Option Nat`; with `←`, later lines receive
  `x : Nat` only in the successful case. `return x` wraps the result
  in `some`. You can type the arrow as `<-`.

  TODO: Implement both functions using `safeDivide` and `do` notation.
-/

def safeDivide (a b : Nat) : Option Nat :=
  if b == 0 then none else some (a / b)

-- Divide `a` by `b`, then divide that result by `c`.
-- Returns `none` if `b == 0` or `c == 0`.
-- Example: `divideThenDivide 100 5 4 == some 5`
def divideThenDivide (a b c : Nat) : Option Nat := do
  sorry

-- Divide `a` by `b` and `c` by `d`, then return the sum of the two quotients.
-- Returns `none` if `b == 0` or `d == 0`.
-- Example: `safeSumDiv 10 2 9 3 == some 8`
def safeSumDiv (a b c d : Nat) : Option Nat := do
  sorry
