import Group.eq_inv_of_mul_eq_one

namespace Algebra

/- # Uniqueness of inverses (flipped)

The symmetry of `eq_inv_of_mul_eq_one`. Handy when a goal starts with `(...)⁻¹`.
-/
theorem inv_eq_of_mul_eq_one {G : Type _} [Group G] (a b : G) (h : a * b = 1) : a⁻¹ = b := by
  sorry

end Algebra
