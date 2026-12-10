import Ring.mul_zero

namespace Algebra

/- # Negating the left factor of a product

Like `0 * a = 0`, the sign rule `-a * b = -(a * b)` is a theorem, not an axiom.
What do you need to add to `-a * b` to check that it is the additive inverse of
`a * b`?
-/
theorem neg_mul {R : Type _} [Ring R] (a b : R) : -a * b = -(a * b) := by
  sorry

end Algebra
