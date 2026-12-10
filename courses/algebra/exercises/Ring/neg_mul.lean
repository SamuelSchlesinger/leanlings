import Ring.zero_mul

namespace Algebra

/- # Sign rules for multiplication

Like `0 * a = 0`, the sign rules `-a * b = -(a * b)` and `a * -b = -(a * b)` are
theorems, not axioms. Show each product adds to `a * b` to give `0`, then
finish with `neg_eq_of_add_eq_zero` (remembering that `Ring` multiplication need
not commute, so left and right factors need separate proofs).
-/

-- Factor with `← Ring.right_distrib`, then apply `neg_eq_of_add_eq_zero`.
theorem neg_mul {R : Type _} [Ring R] (a b : R) : -a * b = -(a * b) := by
  sorry

-- Factor with `← Ring.left_distrib`, then apply `neg_eq_of_add_eq_zero`.
theorem mul_neg {R : Type _} [Ring R] (a b : R) : a * -b = -(a * b) := by
  sorry

end Algebra
