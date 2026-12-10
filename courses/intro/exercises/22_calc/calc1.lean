/- # Calc 1: Step-by-Step Proofs

  `calc` lets you write proofs as a chain of equalities (keep each `_ = ...`
  step indented on its own line):

    calc expression
        _ = step1 := by rw [h1]
        _ = step2 := by rw [h2]

  Each step uses a tactic (or a direct proof term without `by`).
  This makes complex proofs readable and structured.

  The second theorem introduces `∀` ("for all", type `\forall`):
  `h1 : ∀ x, f x = g x + 1` says the equation holds for every `x`, so
  `rw [h1]` can rewrite `f` applied to any expression.

  TODO: Complete each `calc` chain using the given hypotheses.
-/

-- The `calc` skeleton is provided; fill in the two justifications.
theorem calc_rewrite (f : Nat → Nat) (h1 : f 0 = 3) (h2 : f 3 = 7) :
    f (f 0) = 7 := by
  calc f (f 0)
      _ = f 3 := by sorry
      _ = 7   := by sorry

-- Write your own multi-line `calc` chain from `f 5` to `11`.
theorem calc_chain (f g : Nat → Nat)
    (h1 : ∀ x, f x = g x + 1)
    (h2 : ∀ x, g x = x * 2) :
    f 5 = 11 := by
  sorry
