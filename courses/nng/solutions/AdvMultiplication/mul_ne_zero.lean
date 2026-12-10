-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import AdvMultiplication.mul_right_eq_one

namespace MyNat

/-- If $a \neq 0$ and $b \neq 0$, then $ab \neq 0$. -/
theorem mul_ne_zero (a b : ℕ) (ha : a ≠ 0) (hb : b ≠ 0) : a * b ≠ 0 := by
  obtain ⟨c, hc⟩ := eq_succ_of_ne_zero a ha
  obtain ⟨d, hd⟩ := eq_succ_of_ne_zero b hb
  rewrite [hc, hd]
  rewrite [mul_succ, add_succ]
  symm
  apply zero_ne_succ

end MyNat
