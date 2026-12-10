/- # Quiz 2: Practical Lean

  This quiz combines `do` notation, loops, and polymorphic functions.

  TODO: Complete all definitions.
-/

-- Helper: safe division (returns none when dividing by zero)
def safeDivide (a b : Nat) : Option Nat :=
  if b == 0 then none else some (a / b)

-- 1. Use do notation to chain two safe divisions:
--    divide a by b, then divide the result by c.
def safeDivTwice (a b c : Nat) : Option Nat := do
  sorry

-- 2. Use `Id.run do` with a mutable variable and `for` loop.
--    Compute 1^2 + 2^2 + ... + n^2 (0 when n = 0).
--    Note: `List.range n` produces `[0, 1, ..., n - 1]`.
def sumOfSquares (n : Nat) : Nat := Id.run do
  sorry

-- 3. Polymorphic function: count how many times `target`
--    appears in the list. Needs [BEq α] constraint.
def countOccurrences [BEq α] (target : α) (l : List α) : Nat :=
  sorry
