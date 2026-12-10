/- # Nat Proofs 1: Addition Properties

  A quick warm-up on standard `Nat` addition laws before tackling `sumTo`
  by induction. `omega` closes all of these directly; for extra practice,
  try closing each goal using the named library lemma (or by `induction`).

  Library lemmas in `Nat`:
  - `Nat.add_comm`:  `n + m = m + n`
  - `Nat.add_assoc`: `(a + b) + c = a + (b + c)`
  - `Nat.zero_add`:  `0 + n = n`
  - `Nat.add_zero`:  `n + 0 = n`

  TODO: Prove these properties (try both automation and explicit lemmas).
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
