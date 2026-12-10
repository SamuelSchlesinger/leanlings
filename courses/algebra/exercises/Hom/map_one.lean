/- # Homomorphisms preserve the identity

A **group homomorphism** `f : GroupHom G H` consists of a function
`f.toFun : G → H` (write `f.toFun a`, not `f a`) satisfying one axiom:

  `f.map_mul : ∀ a b : G, f.toFun (a * b) = f.toFun a * f.toFun b`

It does *not* assume `f.toFun 1 = 1`! For monoids that fails (sending every
natural number to `0` preserves `*`, yet `0 ≠ 1`). In a group, however, the
target group `H` has cancellation, and every idempotent must be `1`.
-/
import Division.div_mul_cancel

namespace Algebra

theorem map_one {G H : Type _} [Group G] [Group H] (f : GroupHom G H) : f.toFun 1 = 1 := by
  sorry

end Algebra
