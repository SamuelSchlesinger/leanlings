import Group.cancel_laws

namespace Algebra

theorem inv_one {G : Type _} [Group G] : (1 : G)⁻¹ = 1 := by
  have h := Group.inv_mul_cancel (1 : G)
  rw [mul_one] at h
  exact h

end Algebra
