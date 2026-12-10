/- # Nat Proofs 2: Order Properties

  `Nat` has a natural ordering `≤`. `omega` closes all four goals below;
  for extra practice, you can also apply the library lemmas directly:
  - `Nat.le_trans`: `a ≤ b → b ≤ c → a ≤ c`
  - `Nat.add_le_add_right`: `a ≤ b → a + c ≤ b + c`
  - `Nat.le_antisymm`: `a ≤ b → b ≤ a → a = b`

  TODO: Prove these ordering properties.
-/

-- Transitivity of `≤`
theorem my_le_trans (a b c : Nat) (h1 : a ≤ b) (h2 : b ≤ c) : a ≤ c := by
  sorry

-- Adding preserves `≤`
theorem add_le_add (a b c : Nat) (h : a ≤ b) : a + c ≤ b + c := by
  sorry

-- A number is less than or equal to its double
theorem le_double (n : Nat) : n ≤ 2 * n := by
  sorry

-- If `a ≤ b` and `b ≤ a`, then `a = b` (antisymmetry)
theorem le_antisymm' (a b : Nat) (h1 : a ≤ b) (h2 : b ≤ a) : a = b := by
  sorry
