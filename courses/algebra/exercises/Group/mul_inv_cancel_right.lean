import Group.inv_mul_cancel_right

namespace Algebra

/- # Canceling on the right, other order

Same shape as `inv_mul_cancel_right`, now with `b` before `b⁻¹`.
-/
theorem mul_inv_cancel_right {G : Type _} [Group G] (a b : G) : a * b * b⁻¹ = a := by
  sorry

end Algebra
