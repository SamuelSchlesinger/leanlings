import Group.eq_of_mul_inv_eq_one

namespace Algebra

/- # Inverse equality to product equation

The easy converse to `eq_inv_of_mul_eq_one`: substitute `h` and cancel.
-/
theorem mul_eq_one_of_eq_inv {G : Type _} [Group G] (a b : G) (h : a = b⁻¹) : a * b = 1 := by
  sorry

end Algebra
