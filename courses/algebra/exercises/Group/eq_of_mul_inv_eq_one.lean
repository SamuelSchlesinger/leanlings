import Group.mul_inv_rev

namespace Algebra

/- # Equal when the quotient is 1

If `a * b⁻¹ = 1`, then `a = b`. Notice `inv_mul_cancel_right` can make this
proof very short.
-/
theorem eq_of_mul_inv_eq_one {G : Type _} [Group G] (a b : G) (h : a * b⁻¹ = 1) : a = b := by
  sorry

end Algebra
