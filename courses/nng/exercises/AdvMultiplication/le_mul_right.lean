-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import AdvMultiplication.one_le_of_ne_zero

namespace MyNat

/-
If a product `a * b` is nonzero, then `a ≤ a * b`. Notice why the hypothesis
`a * b ≠ 0` matters: when `a = 1` and `b = 0`, the claim is false. The previous
three lemmas give you the ingredients you need.
-/
/-- If `a * b ≠ 0`, then `a ≤ a * b`. -/
theorem le_mul_right (a b : ℕ) (h : a * b ≠ 0) : a ≤ a * b := by
  sorry

end MyNat
