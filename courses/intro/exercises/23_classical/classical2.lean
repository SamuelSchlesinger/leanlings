/- # Classical Logic 2: Contrapositive

  The contrapositive of `P → Q` is `¬Q → ¬P`.
  Proving the contrapositive is often easier.

  Constructively: `(P → Q) → (¬Q → ¬P)` is always provable.
    (Given P, apply h to get Q, then ¬Q gives a contradiction.)

  Classically: `(¬Q → ¬P) → (P → Q)` needs `Classical.em`.
    (Given `P`, we can't prove `Q` directly without a case split on
     whether `Q` holds or not; if `¬Q`, then `h` yields `¬P`, contradicting `P`.)

  TODO: Prove both directions.
-/

-- Constructive direction (doesn't need classical logic)
theorem contrapositive (P Q : Prop) (h : P → Q) : ¬Q → ¬P := by
  sorry

-- Classical direction (needs excluded middle)
theorem contrapositive_reverse (P Q : Prop) (h : ¬Q → ¬P) : P → Q := by
  sorry

-- Case-split on `P` using `Classical.em`
theorem not_or_of_imp (P Q : Prop) (h : P → Q) : ¬P ∨ Q := by
  sorry
