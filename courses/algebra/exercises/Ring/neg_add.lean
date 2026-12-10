import Ring.neg_eq_of_add_eq_zero

namespace Algebra

/- # Negating a sum

The additive mirror of `mul_inv_rev`: show that `-b + -a` adds to `a + b` to
give `0`, then apply `neg_eq_of_add_eq_zero`. (This even avoids `Ring.add_comm`
in the proof, keeping the parallel with non-abelian groups exact.)
-/
theorem neg_add {R : Type _} [Ring R] (a b : R) : -(a + b) = -b + -a := by
  sorry

end Algebra
