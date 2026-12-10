-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import AdvMultiplication.one_le_of_ne_zero

namespace MyNat

/-- If `a * b ≠ 0`, then `a ≤ a * b`. -/
theorem le_mul_right (a b : ℕ) (h : a * b ≠ 0) : a ≤ a * b := by
  have hb : b ≠ 0 := mul_left_ne_zero a b h
  have h1b : 1 ≤ b := one_le_of_ne_zero b hb
  have hmul : 1 * a ≤ b * a := mul_le_mul_right 1 b a h1b
  rewrite [one_mul, mul_comm] at hmul
  exact hmul

end MyNat
