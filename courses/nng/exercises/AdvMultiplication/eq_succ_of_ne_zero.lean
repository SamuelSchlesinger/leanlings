-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import AdvMultiplication.mul_left_ne_zero

namespace MyNat

/-
Multiplication usually makes a number bigger, but multiplication by zero can make
it smaller. Thus many lemmas about inequalities and multiplication need the
hypothesis `a ≠ 0`. Here is a key lemma that enables us to use this hypothesis.

When you reach contradictory proofs `hp : P` and `hnp : ¬ P`, `exact absurd hp hnp`
closes any goal (for example, `rfl : 0 = 0` against `ha : 0 ≠ 0`).
-/
/-- If $a \neq 0$, then $a$ is the successor of some natural number. -/
theorem eq_succ_of_ne_zero (a : ℕ) (ha : a ≠ 0) : ∃ n, a = succ n := by
  sorry

end MyNat
