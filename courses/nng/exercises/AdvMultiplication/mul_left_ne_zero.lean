-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import AdvMultiplication.mul_le_mul_right

namespace MyNat

/-
The goal `b ≠ 0` means `b = 0 → False`. Introduce `b = 0` with `intro`,
then `apply h` to turn the goal `False` into `a * b = 0`.
-/
/-- If $ab \neq 0$, then $b \neq 0$. -/
theorem mul_left_ne_zero (a b : ℕ) (h : a * b ≠ 0) : b ≠ 0 := by
  sorry

end MyNat
