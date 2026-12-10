-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import LessOrEqual.succ_le_succ

namespace MyNat

/-- If $x \leq 1$ then either $x = 0$ or $x = 1$. -/
theorem le_one (x : ℕ) (hx : x ≤ 1) : x = 0 ∨ x = 1 := by
  cases x using MyNat.casesOn' with
  | zero =>
    left
    rfl
  | succ y =>
    rewrite [one_eq_succ_zero] at hx
    have hy : y ≤ 0 := succ_le_succ y 0 hx
    have hy0 : y = 0 := le_zero y hy
    right
    rewrite [hy0, one_eq_succ_zero]
    rfl

end MyNat
