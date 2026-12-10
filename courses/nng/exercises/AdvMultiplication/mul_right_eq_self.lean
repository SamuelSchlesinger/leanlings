-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import AdvMultiplication.mul_left_cancel

namespace MyNat

/-
This finishes the world's cancellation story: given `a ≠ 0` and `a * b = a`,
show `b = 1`. (When `a = 0`, the hypothesis holds for every `b`.)
Use the previous cancellation lemma.
-/
/-- If `a ≠ 0` and `a * b = a`, then `b = 1`. -/
theorem mul_right_eq_self (a b : ℕ) (ha : a ≠ 0) (h : a * b = a) : b = 1 := by
  sorry

end MyNat
