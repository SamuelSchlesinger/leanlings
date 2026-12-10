import Group.mul_right_cancel

namespace Algebra

/- # Double inverse

Inversion is an involution: undoing `a⁻¹` brings back `a`. Both `a⁻¹⁻¹` and `a`
invert `a⁻¹`.
-/
theorem inv_inv {G : Type _} [Group G] (a : G) : a⁻¹⁻¹ = a := by
  sorry

end Algebra
