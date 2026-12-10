import Group.mul_inv_cancel_left

namespace Algebra

/- # Canceling an inverse pair on the right

`a * b⁻¹ * b` parses as `(a * b⁻¹) * b`. Move the parentheses to cancel on
the right instead of the left.
-/
theorem inv_mul_cancel_right {G : Type _} [Group G] (a b : G) : a * b⁻¹ * b = a := by
  sorry

end Algebra
