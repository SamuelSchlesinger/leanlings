/- # Natural Number Proofs 2: Induction with calc

  `omega` handles linear arithmetic, not products of two variables like
  `n * (n + 1)`. For `sumTo_formula`, combine `induction` with explicit
  rewrites or a `calc` chain (Unit 22):

  1. `induction n with` to split into `zero` and `succ k ih`
  2. `simp [sumTo]` to expose `sumTo (k + 1) = sumTo k + (k + 1)`
  3. Distribute `2 * (...)`, apply `ih`, and factor out `(k + 1)`

  Useful lemmas:
  - `Nat.mul_add`: `a * (b + c) = a * b + a * c`
  - `Nat.add_mul`: `(a + b) * c = a * c + b * c`
  - `Nat.mul_comm`: `a * b = b * a`

  `sumTo_mono` does not need induction; unfolding `sumTo` is enough.

  TODO: Prove `sumTo_formula` (by induction) and `sumTo_mono`.
-/

-- Sum of first n natural numbers
def sumTo : Nat → Nat
  | 0 => 0
  | n + 1 => sumTo n + (n + 1)

-- Gauss's formula: sumTo n = n * (n + 1) / 2
-- Since we're using Nat (no fractions), prove the doubled version:
theorem sumTo_formula (n : Nat) : 2 * sumTo n = n * (n + 1) := by
  sorry

-- Sum is monotone
theorem sumTo_mono (n : Nat) : sumTo n ≤ sumTo (n + 1) := by
  sorry
