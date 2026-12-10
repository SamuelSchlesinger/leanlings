import Group.mul_inv_cancel_right

namespace Algebra

/- # The inverse of the identity

The neutral action is its own inverse. When specializing an inverse axiom to
`1`, annotate the type so Lean knows which group `1` lives in (e.g. `(1 : G)`).
-/
theorem inv_one {G : Type _} [Group G] : (1 : G)⁻¹ = 1 := by
  sorry

end Algebra
