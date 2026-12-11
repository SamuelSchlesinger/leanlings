import Division.div_basics

namespace Algebra

theorem mul_div_cancel {G : Type _} [Group G] (a b : G) : a * b / b = a := by
  rw [div_eq, mul_inv_cancel_right]

theorem div_mul_cancel {G : Type _} [Group G] (a b : G) : a / b * b = a := by
  rw [div_eq, inv_mul_cancel_right]

end Algebra
