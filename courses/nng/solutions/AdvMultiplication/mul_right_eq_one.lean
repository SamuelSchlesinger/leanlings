-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import AdvMultiplication.le_mul_right

namespace MyNat

/-- If `x * y = 1`, then `x = 1`. -/
theorem mul_right_eq_one (x y : ℕ) (h : x * y = 1) : x = 1 := by
  have hne : x * y ≠ 0 := by
    rewrite [h]
    exact one_ne_zero
  have hle : x ≤ x * y := le_mul_right x y hne
  rewrite [h] at hle
  rcases le_one x hle with h0 | h1
  · rewrite [h0, zero_mul] at h
    exact absurd h.symm one_ne_zero
  · exact h1

end MyNat
