import CommRing.mul_rotate

namespace Algebra

/- # Square of a sum

In `2x2` matrices, `(A + B)^2 = A^2 + A*B + B*A + B^2`, and the middle two
terms cannot merge. In a `CommRing`, `b * a = a * b`. Reuse `mul_add_mul` from
`Ring` instead of distributing from scratch.
-/
theorem sq_expand {R : Type _} [CommRing R] (a b : R) : (a + b) * (a + b) = a * a + a * b + (a * b + b * b) := by
  sorry

end Algebra
