import CommRing.comm_ring

namespace Algebra

theorem mul_inv_cancel {F : Type _} [Field F] (a : F) (ha : a ≠ 0) : a * a⁻¹ = 1 := by
  exact Field.mul_inv_cancel a ha

theorem inv_mul_cancel {F : Type _} [Field F] (a : F) (ha : a ≠ 0) : a⁻¹ * a = 1 := by
  rw [CommRing.mul_comm]
  exact mul_inv_cancel a ha

end Algebra
