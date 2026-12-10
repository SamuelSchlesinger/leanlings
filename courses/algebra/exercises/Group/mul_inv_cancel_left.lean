import Group.inv_mul_cancel_left

namespace Algebra

/- # Canceling on the left, other order

Same idea as `inv_mul_cancel_left`, now with `a` before `a⁻¹`.
-/
theorem mul_inv_cancel_left {G : Type _} [Group G] (a b : G) : a * (a⁻¹ * b) = b := by
  sorry

end Algebra
