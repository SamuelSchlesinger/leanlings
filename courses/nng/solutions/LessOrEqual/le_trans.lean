-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import LessOrEqual.le_succ_self

namespace MyNat

/-- If `x ≤ y` and `y ≤ z`, then `x ≤ z`. -/
theorem le_trans (x y z : ℕ) (hxy : x ≤ y) (hyz : y ≤ z) : x ≤ z := by
  obtain ⟨a, ha⟩ := hxy
  obtain ⟨b, hb⟩ := hyz
  refine ⟨a + b, ?_⟩
  rewrite [hb, ha]
  exact add_assoc x a b

end MyNat
