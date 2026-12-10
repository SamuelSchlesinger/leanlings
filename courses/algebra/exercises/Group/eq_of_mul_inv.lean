import Group.inv_unique

namespace Algebra

/- # Testing equality with a quotient

Two group elements are equal iff `a * b⁻¹ = 1`, and substituting `a = b⁻¹` turns
a product directly into `1`.
-/

-- Cancel `b⁻¹` by multiplying on the right by `b`.
theorem eq_of_mul_inv_eq_one {G : Type _} [Group G] (a b : G) (h : a * b⁻¹ = 1) : a = b := by
  sorry

-- Easy converse to `eq_inv_of_mul_eq_one`.
theorem mul_eq_one_of_eq_inv {G : Type _} [Group G] (a b : G) (h : a = b⁻¹) : a * b = 1 := by
  sorry

end Algebra
