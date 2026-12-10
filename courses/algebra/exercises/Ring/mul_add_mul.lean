import Ring.neg_mul_neg

namespace Algebra

/- # FOIL without commutativity

Distribute `(a + b)` over `c + d` (`Ring.left_distrib`) first so the four terms
land in the exact grouping `a * c + b * c + (a * d + b * d)`, keeping factor
order unchanged. Notice this holds even for non-commutative rings like matrices.
-/
theorem mul_add_mul {R : Type _} [Ring R] (a b c d : R) : (a + b) * (c + d) = a * c + b * c + (a * d + b * d) := by
  sorry

end Algebra
