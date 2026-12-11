/- # Commutative rings

A **commutative ring** adds one axiom to `Ring`:

  `CommRing.mul_comm : ∀ a b : R, a * b = b * a`

Both results below fail in a non-commutative ring such as `2x2` matrices, where
`(A + B)^2 = A^2 + A*B + B*A + B^2` cannot merge its two middle terms.
-/
import Ring.sub_distrib

namespace Algebra

-- Rotate `a` past `b * c` using `mul_assoc` and `CommRing.mul_comm`.
theorem mul_rotate {R : Type _} [CommRing R] (a b c : R) : a * b * c = b * c * a := by
  sorry

-- Expand `(a + b) * (a + b)` via `mul_add_mul`, then swap `b * a`.
theorem sq_expand {R : Type _} [CommRing R] (a b : R) : (a + b) * (a + b) = a * a + a * b + (a * b + b * b) := by
  sorry

end Algebra
