import Ring.neg_mul

namespace Algebra

/- # Negating the right factor of a product

The right-hand mirror of `neg_mul`. Because `Ring` does not assume
multiplicative commutativity (think `2x2` matrices), you need a separate proof
via `Ring.left_distrib`.
-/
theorem mul_neg {R : Type _} [Ring R] (a b : R) : a * -b = -(a * b) := by
  sorry

end Algebra
