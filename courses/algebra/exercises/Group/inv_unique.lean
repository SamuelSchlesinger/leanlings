import Group.inv_inv

namespace Algebra

/- # Uniqueness of inverses

Just as a group has only one identity, each element `a` has only one inverse:
any right inverse `b` with `a * b = 1` must equal `a⁻¹`. Both orientations are
worth keeping as lemmas for later `exact` and `rw` steps.
-/

-- Multiply `a * b = 1` on the left by `a⁻¹`.
theorem eq_inv_of_mul_eq_one {G : Type _} [Group G] (a b : G) (h : a * b = 1) : b = a⁻¹ := by
  sorry

-- Symmetry of `eq_inv_of_mul_eq_one`, oriented for `(...)⁻¹` goals.
theorem inv_eq_of_mul_eq_one {G : Type _} [Group G] (a b : G) (h : a * b = 1) : a⁻¹ = b := by
  sorry

end Algebra
