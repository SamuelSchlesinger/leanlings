/- # Multiplicative inverses in a field

A **field** is a nontrivial `CommRing` whose nonzero elements are invertible.
Its three new axioms stay qualified:

  `Field.mul_inv_cancel : ∀ a : F, a ≠ 0 → a * a⁻¹ = 1`
  `Field.inv_zero       : (0 : F)⁻¹ = 0`
  `Field.zero_ne_one    : (0 : F) ≠ 1`

Expose both right- and left-inverse cancellation inside `Algebra` (supplying the
nonzero proof `ha : a ≠ 0`).
-/
import CommRing.comm_ring

namespace Algebra

-- Right inverse cancellation directly from the field axiom.
theorem mul_inv_cancel {F : Type _} [Field F] (a : F) (ha : a ≠ 0) : a * a⁻¹ = 1 := by
  sorry

-- Left inverse cancellation via `CommRing.mul_comm`.
theorem inv_mul_cancel {F : Type _} [Field F] (a : F) (ha : a ≠ 0) : a⁻¹ * a = 1 := by
  sorry

end Algebra
