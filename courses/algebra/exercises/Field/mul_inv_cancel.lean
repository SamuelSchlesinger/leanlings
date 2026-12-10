/- # Right inverse in a field

A **field** is a nontrivial `CommRing` whose nonzero elements are invertible.
Its three new axioms stay qualified:

  `Field.mul_inv_cancel : ∀ a : F, a ≠ 0 → a * a⁻¹ = 1`
  `Field.inv_zero       : (0 : F)⁻¹ = 0`
  `Field.zero_ne_one    : (0 : F) ≠ 1`

This first exercise simply exposes `Field.mul_inv_cancel` inside `Algebra`
as the unqualified theorem `mul_inv_cancel` (supplying `ha : a ≠ 0`).
-/
import CommRing.sq_expand

namespace Algebra

theorem mul_inv_cancel {F : Type _} [Field F] (a : F) (ha : a ≠ 0) : a * a⁻¹ = 1 := by
  sorry

end Algebra
