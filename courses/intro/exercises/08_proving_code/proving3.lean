/- # Proving Code 3: Proving General Properties

  You've proved facts about specific values and about
  variables. Now prove properties that combine function definitions
  with linear arithmetic.

  Pattern: unfold the definition (`unfold` or `simp [...]`), then let
  linear arithmetic finish the goal.

  Notice `double_le` takes a hypothesis parameter `(h : a ≤ b)`
  (`≤` can be typed as `<=` or `\le`). It names an assumption in
  the proof context that `omega` can use automatically.

  In the next unit we switch briefly to direct proof terms for
  propositions, then return to tactics in Unit 10.

  TODO: Complete the proofs.
-/

def double (n : Nat) : Nat := n + n

-- double n is the same as 2 * n
theorem double_is_mul2 (n : Nat) : double n = 2 * n := by
  sorry

-- double preserves the ≤ ordering
theorem double_le (a b : Nat) (h : a ≤ b) : double a ≤ double b := by
  sorry

-- Composing double with itself
theorem double_double (n : Nat) : double (double n) = 4 * n := by
  sorry
