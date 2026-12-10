-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import Power.zero_pow_succ

namespace MyNat

/-
Unfold `1` as a successor to turn `a ^ 1` into `a ^ 0 * a`.
-/
/-- For all naturals `a`, `a ^ 1 = a`. -/
theorem pow_one (a : ℕ) : a ^ 1 = a := by
  sorry

end MyNat
