/- # Quiz 2: Practical Lean

  This quiz combines all five practical programming topics from Units 14-18:
  `Option` and `Except` chaining with `do`, `Id.run do` loops, polymorphic
  functions with `[BEq α]`, `Array` transformations, pairs with implicit type
  arguments, and organizing helpers with `namespace` / `open`.

  Work through one numbered part at a time. Remember that `Except` has no
  built-in `BEq` instance, so test `checkBounds` with `#eval` rather than `==`.

  TODO: Complete all 6 parts below.
-/

-- Helper for part 1: safe division (returns none when dividing by zero)
def safeDivide (a b : Nat) : Option Nat :=
  if b == 0 then none else some (a / b)

-- 1. Use `do` notation to chain two safe divisions:
--    divide `a` by `b`, then divide the result by `c`.
def safeDivTwice (a b c : Nat) : Option Nat := do
  sorry

-- 2. Use `Id.run do` with a mutable variable and `for` loop.
--    Compute 1^2 + 2^2 + ... + n^2 (0 when n = 0).
--    Note: `List.range n` produces `[0, 1, ..., n - 1]`.
def sumOfSquares (n : Nat) : Nat := Id.run do
  sorry

-- 3. Polymorphic function: count how many times `target`
--    appears in the list. Needs `[BEq α]` constraint.
def countOccurrences [BEq α] (target : α) (l : List α) : Nat :=
  sorry

-- Helpers for part 4: bounds checks returning `Except String Nat`
def requireMin (lo n : Nat) : Except String Nat :=
  if n >= lo then .ok n else .error "too small"

def requireMax (hi n : Nat) : Except String Nat :=
  if n <= hi then .ok n else .error "too large"

-- 4. Use `do` notation with `Except` to check that `lo ≤ n` and `n ≤ hi`.
--    Run `requireMin lo n` first, then `requireMax hi` on the result.
def checkBounds (lo hi n : Nat) : Except String Nat := do
  sorry

-- 5. Arrays: keep only elements strictly greater than `limit` and square each
--    one, preserving order. For example, `squaresAbove 2 #[1, 2, 3, 4]` gives
--    `#[9, 16]`.
def squaresAbove (limit : Nat) (a : Array Nat) : Array Nat :=
  sorry

-- 6. Namespaces, pairs, and implicit type arguments:
--    Inside `PairUtils`, implement:
--    - `mapFst`: apply `f` to the first component of `p`, leaving the second unchanged.
--    - `swapPair`: swap the two components of `p`.
namespace PairUtils
  def mapFst {α β γ : Type} (f : α → γ) (p : α × β) : γ × β :=
    sorry

  def swapPair {α β : Type} (p : α × β) : β × α :=
    sorry
end PairUtils

-- Use `open PairUtils in` with `swapPair` and `mapFst`:
-- swap `p : String × Nat` to `(n, s)`, then add 1 to the number.
-- For example, `swapAndBump ("hi", 4)` gives `(5, "hi")`.
def swapAndBump (p : String × Nat) : Nat × String :=
  sorry
