import Division.mul_div_cancel

namespace Algebra

/- # Right multiplication undoes division

Mirror of `mul_div_cancel`: after `div_eq`, `inv_mul_cancel_right` finishes it.
-/
theorem div_mul_cancel {G : Type _} [Group G] (a b : G) : a / b * b = a := by
  sorry

end Algebra
