/- # Inverse of a product in a commutative group

A **commutative group** adds one axiom to `Group`:

  `CommGroup.mul_comm : ∀ a b : G, a * b = b * a`

Now socks and shoes commute! Combine `mul_inv_rev` with commutativity.
-/
import Group.conj_cancel

namespace Algebra

theorem mul_inv {G : Type _} [CommGroup G] (a b : G) : (a * b)⁻¹ = a⁻¹ * b⁻¹ := by
  sorry

end Algebra
