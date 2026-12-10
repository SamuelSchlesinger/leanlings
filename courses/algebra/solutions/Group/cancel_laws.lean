import Monoid.id_unique

namespace Algebra

theorem inv_mul_cancel_left {G : Type _} [Group G] (a b : G) : a⁻¹ * (a * b) = b := by
  rw [← mul_assoc, Group.inv_mul_cancel, one_mul]

theorem mul_inv_cancel_left {G : Type _} [Group G] (a b : G) : a * (a⁻¹ * b) = b := by
  rw [← mul_assoc, Group.mul_inv_cancel, one_mul]

theorem inv_mul_cancel_right {G : Type _} [Group G] (a b : G) : a * b⁻¹ * b = a := by
  rw [mul_assoc, Group.inv_mul_cancel, mul_one]

theorem mul_inv_cancel_right {G : Type _} [Group G] (a b : G) : a * b * b⁻¹ = a := by
  rw [mul_assoc, Group.mul_inv_cancel, mul_one]

end Algebra
