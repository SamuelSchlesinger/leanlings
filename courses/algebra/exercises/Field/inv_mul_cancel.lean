import Field.mul_inv_cancel

namespace Algebra

/- # Left inverse in a field

Because multiplication is commutative in a field (`CommRing.mul_comm`), the
left-inverse law follows from `mul_inv_cancel`.
-/
theorem inv_mul_cancel {F : Type _} [Field F] (a : F) (ha : a ≠ 0) : a⁻¹ * a = 1 := by
  sorry

end Algebra
