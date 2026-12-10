/- # Propositions 3: Negation and Implication

  - `A → B` (implication): a function from a proof of `A` to a proof of `B`.
    Proved by `fun (h : A) => ...proof of B...`

  - `¬A` (negation, type `\not`): defined as `A → False`.
    To prove `¬A`, assume `A` and derive a contradiction.

  - `absurd : P → ¬P → Q` (for propositions `P Q : Prop`) derives
    anything from a contradiction.

  These proofs are written as function expressions (term-mode).
  In the next module, you'll extend the tactic mode from unit 8
  to build these logical proofs step by step.

  TODO: Provide proofs for each theorem using `fun`.
-/

-- Implication: if we know P, we can prove P
theorem identity (P : Prop) : P → P :=
  sorry

-- If we know P and P → Q, we can prove Q
theorem modus_ponens (P Q : Prop) : P → (P → Q) → Q :=
  sorry

-- From a contradiction (P and ¬P), we can prove anything
theorem contradiction (P Q : Prop) : P → ¬P → Q :=
  sorry
