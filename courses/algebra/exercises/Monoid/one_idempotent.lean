import Monoid.id_unique_right

namespace Algebra

/- # The identity is idempotent

An element is idempotent if `e * e = e`. In a monoid, `1` is not necessarily
the *only* idempotent: on `Bool` under `&&`, `false * false = false` too.
(Later in `Group`, `1` *is* the only idempotent.)
-/
theorem one_idempotent {M : Type _} [Monoid M] : (1 : M) * 1 = 1 := by
  sorry

end Algebra
