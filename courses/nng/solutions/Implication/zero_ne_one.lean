-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import Implication.ne

namespace MyNat

/-- $0\neq1$. -/
theorem zero_ne_one : (0 : ℕ) ≠ 1 := by
  intro h
  rewrite [one_eq_succ_zero] at h
  exact zero_ne_succ 0 h

end MyNat
