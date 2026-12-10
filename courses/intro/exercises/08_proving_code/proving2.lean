/- # Proving Code 2: Tactic Proofs

  When a proof involves *variables* (not concrete values),
  you can't always rely on `rfl`. Instead, use tactic mode
  by writing `by`:

    theorem foo : ... := by
      tactic_here

  Useful tactics:
  - `rfl`: closes an equality when the sides are equal by definition
  - `unfold f`: replaces `f` with its definition, so you can keep working
  - `simp [f]`: unfolds function `f` and simplifies
  - `omega`: solves linear arithmetic over `Nat` and `Int`

  A variable alone does not prevent `rfl`: `triple n` unfolds to
  `3 * n`, so those expressions are equal by definition for any `n`.
  By contrast, `0 + n = n` is not definitional because `Nat.add`
  recurses on its second argument, so `rfl` fails there and arithmetic
  reasoning is needed. Similarly, unfolding `double` inside `double_add`
  leaves additions grouped differently.

  You can run consecutive tactics on separate lines (or separated by `;`).
  Inspect the goal after each tactic: `simp` may already finish it, so
  only add `omega` if a goal remains.

  TODO: Complete each proof below using the smallest tactic that fits.
-/

def double (n : Nat) : Nat := n + n

def triple (n : Nat) : Nat := 3 * n

-- Concrete equality
theorem triple_0 : triple 0 = 0 := by
  sorry

-- Holds by definition even with a variable `n`
theorem triple_def (n : Nat) : triple n = 3 * n := by
  sorry

-- Not equal by definition (`0 + n` cannot reduce until `n` is known)
theorem zero_add (n : Nat) : 0 + n = n := by
  sorry

-- Unfold `double`, then close the resulting arithmetic equality
theorem double_add (a b : Nat) : double (a + b) = double a + double b := by
  sorry
