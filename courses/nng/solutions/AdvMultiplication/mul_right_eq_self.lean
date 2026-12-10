-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import AdvMultiplication.mul_left_cancel

namespace MyNat

/-- If `a ≠ 0` and `a * b = a`, then `b = 1`. -/
theorem mul_right_eq_self (a b : ℕ) (ha : a ≠ 0) (h : a * b = a) : b = 1 := by
  rewrite (config := { occs := .pos [2] }) [← mul_one a] at h
  exact mul_left_cancel a b 1 ha h

end MyNat
