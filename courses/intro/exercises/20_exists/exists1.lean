/- # Existential Proofs 1: Witnesses

  Welcome back to proof mode! Quick refresher of tactics:
  - `rfl`: proves `a = a`
  - `intro h`: introduces a hypothesis
  - `exact e`: closes the goal with expression `e`
  - `simp` / `omega`: simplification / linear arithmetic

  Now for something new: existential quantification.

  `∃ x, P x` means "there exists an x such that P x holds."
  (Type `∃` as `\exists` or `\ex`; type `⟨` and `⟩` as `\langle`/`\rangle`
  or `\<`/`\>`.)

  In tactic mode, provide a witness and a proof:
    exact ⟨witness, proof⟩
    -- or leave the proof of `P witness` as a follow-up goal:
    refine ⟨witness, ?_⟩

  (Mathlib's `use` tactic does the same thing, but it isn't part of
  core Lean, so we use the anonymous constructor `⟨_, _⟩` here.)

  TODO: Prove these existential statements.
-/

-- There exists a natural number greater than 5
theorem exists_gt_five : ∃ n : Nat, n > 5 := by
  sorry

-- There exists a natural number whose double is 10
theorem exists_double : ∃ n : Nat, n + n = 10 := by
  sorry

-- For any n, there exists a number greater than n
theorem exists_greater (n : Nat) : ∃ m : Nat, m > n := by
  sorry
