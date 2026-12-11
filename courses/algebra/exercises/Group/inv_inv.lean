import Group.mul_right_cancel

namespace Algebra

/- # Double inverse and injectivity

Inversion is an involution: undoing `a⁻¹` brings back `a`. Because an
involution is its own left inverse, distinct elements cannot share an inverse.
-/

-- Both `a⁻¹⁻¹` and `a` invert `a⁻¹`.
theorem inv_inv {G : Type _} [Group G] (a : G) : a⁻¹⁻¹ = a := by
  sorry

-- Apply `inv_inv` to recover `a = b` from `a⁻¹ = b⁻¹`.
theorem inv_inj {G : Type _} [Group G] (a b : G) (h : a⁻¹ = b⁻¹) : a = b := by
  sorry

end Algebra
