-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import AdvMultiplication.eq_succ_of_ne_zero

namespace MyNat

/-- If $a \neq 0$, then $1 \le a$. -/
theorem one_le_of_ne_zero (a : ℕ) (ha : a ≠ 0) : 1 ≤ a := by
  obtain ⟨n, hn⟩ := eq_succ_of_ne_zero a ha
  refine ⟨n, ?_⟩
  rewrite [hn, succ_eq_add_one, add_comm]
  rfl

end MyNat
