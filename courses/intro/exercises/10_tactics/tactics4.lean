/- # Tactics 4: simp, omega, and decide

  Three automation tactics that can close goals in one step:

  - `omega`: linear arithmetic over `Nat` and `Int`.
    Use when the goal involves `+`, `-`, `≤`, `<`, or `=` on numbers.

  - `simp`: simplifies using known lemmas and definitions.
    Use when the goal involves list or structure operations, or
    needs rewriting with standard library facts.

  - `decide`: proves decidable propositions by evaluation.
    Use when the goal is a concrete computation (no free variables),
    such as comparisons of specific numbers or finite `Bool` logic.

  Their abilities overlap on concrete examples (e.g., `2 < 5`), so pick
  the tactic that best fits each goal. On the first three goals below,
  the other two tactics will not work on their own.

  TODO: Close each goal below using `omega`, `simp`, or `decide`.
-/

theorem arith1 (a b : Nat) (h : a < b) : a + 1 ≤ b := by
  sorry

theorem arith2 (a b : Nat) : a + b = b + a := by
  sorry

theorem simp_example (l : List Nat) : l ++ [] = l := by
  sorry

theorem decide_example : 2 < 5 := by
  sorry
