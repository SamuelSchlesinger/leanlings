import Group.inv_inj

namespace Algebra

/- # Uniqueness of inverses

Just as a group has only one identity, each element `a` has only one inverse:
any right inverse `b` with `a * b = 1` must equal `a⁻¹`.
-/
theorem eq_inv_of_mul_eq_one {G : Type _} [Group G] (a b : G) (h : a * b = 1) : b = a⁻¹ := by
  sorry

end Algebra
