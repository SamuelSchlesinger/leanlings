/- # Natural Number Proofs 1: Arithmetic and Ordering

  A quick warm-up on standard `Nat` addition and ordering (`≤`) laws before
  tackling `sumTo` by induction in `nat2`. `omega` closes all six goals
  directly; for extra practice, try closing each goal using the named library
  lemmas below (or by `induction`).

  Addition lemmas in `Nat`:
  - `Nat.add_comm`:  `n + m = m + n`
  - `Nat.add_assoc`: `(a + b) + c = a + (b + c)`
  - `Nat.zero_add`:  `0 + n = n`
  - `Nat.add_zero`:  `n + 0 = n`

  Ordering lemmas in `Nat`:
  - `Nat.le_trans`:         `a ≤ b → b ≤ c → a ≤ c`
  - `Nat.add_le_add_right`: `a ≤ b → a + c ≤ b + c`
  - `Nat.le_antisymm`:      `a ≤ b → b ≤ a → a = b`

  TODO: Prove these six properties (try both automation and explicit lemmas).
-/

-- Addition is commutative
theorem my_add_comm (a b : Nat) : a + b = b + a := by
  sorry

-- Addition is associative
theorem my_add_assoc (a b c : Nat) : (a + b) + c = a + (b + c) := by
  sorry

-- Zero is the identity for addition (both sides)
theorem add_zero_both (n : Nat) : 0 + n = n ∧ n + 0 = n := by
  sorry

-- Transitivity of `≤`
theorem my_le_trans (a b c : Nat) (h1 : a ≤ b) (h2 : b ≤ c) : a ≤ c := by
  sorry

-- Adding preserves `≤`
theorem add_le_add (a b c : Nat) (h : a ≤ b) : a + c ≤ b + c := by
  sorry

-- If `a ≤ b` and `b ≤ a`, then `a = b` (antisymmetry)
theorem le_antisymm' (a b : Nat) (h1 : a ≤ b) (h2 : b ≤ a) : a = b := by
  sorry
