/- # Canceling an inverse pair on the left

A **group** adds inverses to `Monoid`. Because inverse laws recur in `Field`,
both group axioms stay qualified:

  `Group.inv_mul_cancel : ∀ a : G, a⁻¹ * a = 1`
  `Group.mul_inv_cancel : ∀ a : G, a * a⁻¹ = 1`

`mul_assoc`, `one_mul`, and `mul_one` remain available unqualified. Reassociate
so `a⁻¹` and `a` are grouped together, then cancel.
-/
import Monoid.bool_one

namespace Algebra

theorem inv_mul_cancel_left {G : Type _} [Group G] (a b : G) : a⁻¹ * (a * b) = b := by
  sorry

end Algebra
