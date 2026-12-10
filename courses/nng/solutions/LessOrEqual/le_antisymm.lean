-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import LessOrEqual.le_zero

namespace MyNat

/-- If $x \leq y$ and $y \leq x$, then $x = y$. -/
theorem le_antisymm (x y : ℕ) (hxy : x ≤ y) (hyx : y ≤ x) : x = y := by
  obtain ⟨a, ha⟩ := hxy
  obtain ⟨b, hb⟩ := hyx
  rewrite [ha]
  rewrite [ha, add_assoc] at hb
  have hab : a + b = 0 := add_right_eq_self x (a + b) hb.symm
  have ha0 : a = 0 := add_right_eq_zero a b hab
  rewrite [ha0, add_zero]
  rfl

end MyNat
