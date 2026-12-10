import CommGroup.comm_rearrange

namespace Algebra

theorem div_self {G : Type _} [Group G] (a : G) : a / a = 1 := by
  rw [div_eq, Group.mul_inv_cancel]

theorem div_one {G : Type _} [Group G] (a : G) : a / 1 = a := by
  rw [div_eq, inv_one, mul_one]

theorem one_div {G : Type _} [Group G] (a : G) : 1 / a = a⁻¹ := by
  rw [div_eq, one_mul]

end Algebra
