/- # Four inverse cancellation laws

A **group** adds two-sided inverses to `Monoid`. Because inverse laws recur in
`Field`, both group axioms stay qualified:

  `Group.inv_mul_cancel : ∀ a : G, a⁻¹ * a = 1`
  `Group.mul_inv_cancel : ∀ a : G, a * a⁻¹ = 1`

`mul_assoc`, `one_mul`, and `mul_one` remain unqualified. In each theorem below,
reassociate so the element sits next to its inverse, cancel to `1`, and drop `1`.
-/
import Monoid.id_unique

namespace Algebra

-- Cancel `a⁻¹` against `a` on the left.
theorem inv_mul_cancel_left {G : Type _} [Group G] (a b : G) : a⁻¹ * (a * b) = b := by
  sorry

-- Cancel `a` against `a⁻¹` on the left.
theorem mul_inv_cancel_left {G : Type _} [Group G] (a b : G) : a * (a⁻¹ * b) = b := by
  sorry

-- Cancel `b⁻¹` against `b` on the right (`a * b⁻¹ * b` means `(a * b⁻¹) * b`).
theorem inv_mul_cancel_right {G : Type _} [Group G] (a b : G) : a * b⁻¹ * b = a := by
  sorry

-- Cancel `b` against `b⁻¹` on the right.
theorem mul_inv_cancel_right {G : Type _} [Group G] (a b : G) : a * b * b⁻¹ = a := by
  sorry

end Algebra
