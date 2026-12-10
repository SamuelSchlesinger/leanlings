/- # Cyclic rotation of three factors

A **commutative ring** adds one axiom to `Ring`:

  `CommRing.mul_comm : ∀ a b : R, a * b = b * a`

Rotate `a` past `b * c` with one associativity step and one `CommRing.mul_comm`.
-/
import Ring.sub_mul

namespace Algebra

theorem mul_rotate {R : Type _} [CommRing R] (a b c : R) : a * b * c = b * c * a := by
  sorry

end Algebra
