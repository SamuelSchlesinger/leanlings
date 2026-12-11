/- # Inverses in a commutative group

A **commutative (abelian) group** adds one axiom to `Group`:

  `CommGroup.mul_comm : ∀ a b : G, a * b = b * a`

Now socks and shoes can come off in either order!
-/
import Group.mul_inv_rev

namespace Algebra

-- Inverses are just elements of `G`, so they commute too.
theorem inv_comm {G : Type _} [CommGroup G] (a b : G) : a⁻¹ * b⁻¹ = b⁻¹ * a⁻¹ := by
  sorry

-- Combine `mul_inv_rev` with commutativity.
theorem mul_inv {G : Type _} [CommGroup G] (a b : G) : (a * b)⁻¹ = a⁻¹ * b⁻¹ := by
  sorry

end Algebra
