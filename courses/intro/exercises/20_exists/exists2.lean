/- # Existential Proofs 2: Destructuring

  Given `h : ∃ x, P x`, destructure it in tactic mode to pull out the
  witness and its proof:

    let ⟨w, hw⟩ := h   -- gives `w` and `hw : P w`

  (In the next unit you will also see `cases h`, which does the same thing.)
  Use `w` and `hw` to build the existential required by the goal. Because
  `P` and `Q` below are arbitrary predicates, you must extract the witness
  from `h` rather than guessing a specific number.

  TODO: Prove these by destructuring the existential hypothesis.
-/

-- Drop the right half of an existential conjunction.
theorem exists_left (P Q : Nat → Prop) (h : ∃ n, P n ∧ Q n) : ∃ m, P m := by
  sorry

-- Build a positive witness from a shifted existential hypothesis.
theorem exists_shift (P : Nat → Prop) (h : ∃ n, P (n + 1)) :
    ∃ m, m > 0 ∧ P m := by
  sorry
