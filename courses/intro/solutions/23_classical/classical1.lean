theorem em_example (P : Prop) : P ∨ ¬P :=
  Classical.em P

theorem dne (P : Prop) (h : ¬¬P) : P := by
  apply Classical.byContradiction
  exact h

theorem by_contradiction_example (P Q : Prop) (h : ¬P → Q) (hnq : ¬Q) : P := by
  apply Classical.byContradiction
  intro hnp
  exact hnq (h hnp)
