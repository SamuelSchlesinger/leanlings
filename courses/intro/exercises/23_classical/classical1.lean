/- # Classical Logic 1: Excluded Middle

  Lean supports classical reasoning via:
  - `Classical.em (P : Prop) : P ∨ ¬P` (law of excluded middle)
  - `Classical.byContradiction : (¬P → False) → P`

  Unlike `decide` (which is constructive and computes a `Bool` only when a
  proposition has a decidable instance), `Classical.em` gives a proof of
  `P ∨ ¬P` for any proposition `P`, without giving an executable algorithm
  to tell which side holds.

  TODO: Prove using classical reasoning.
-/

-- Every proposition is either true or false
theorem em_example (P : Prop) : P ∨ ¬P :=
  sorry

-- Double negation elimination (needs classical logic)
theorem dne (P : Prop) (h : ¬¬P) : P := by
  sorry

-- Proof by contradiction
theorem by_contradiction_example (P Q : Prop) (h : ¬P → Q) (hnq : ¬Q) : P := by
  sorry
