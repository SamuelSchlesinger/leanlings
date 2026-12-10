import Group.mul_left_eq_self

namespace Algebra

/- # Canceling after conjugation

Look at the outer parentheses of `(g * a) * g⁻¹ * g`. It matches
`inv_mul_cancel_right` directly with `g * a` as its first input.
-/
theorem conj_cancel {G : Type _} [Group G] (g a : G) : g * a * g⁻¹ * g = g * a := by
  sorry

end Algebra
