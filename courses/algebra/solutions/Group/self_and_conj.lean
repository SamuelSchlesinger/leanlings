import Group.eq_of_mul_inv

namespace Algebra

theorem mul_right_eq_self {G : Type _} [Group G] (a b : G) (h : a * b = a) : b = 1 := by
  have h2 : a * b = a * 1 := by rw [mul_one]; exact h
  exact mul_left_cancel a b 1 h2

theorem mul_left_eq_self {G : Type _} [Group G] (a b : G) (h : a * b = b) : a = 1 := by
  have h2 : a * b = 1 * b := by rw [one_mul]; exact h
  exact mul_right_cancel a 1 b h2

theorem conj_cancel {G : Type _} [Group G] (g a : G) : g * a * g⁻¹ * g = g * a := by
  exact inv_mul_cancel_right (g * a) g

end Algebra
