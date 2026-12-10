import Group.mul_inv_rev

namespace Algebra

theorem inv_comm {G : Type _} [CommGroup G] (a b : G) : a⁻¹ * b⁻¹ = b⁻¹ * a⁻¹ := by
  rw [CommGroup.mul_comm]

theorem mul_inv {G : Type _} [CommGroup G] (a b : G) : (a * b)⁻¹ = a⁻¹ * b⁻¹ := by
  rw [mul_inv_rev, CommGroup.mul_comm]

end Algebra
