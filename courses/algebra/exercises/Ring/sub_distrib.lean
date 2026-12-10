import Ring.sub_basics

namespace Algebra

/- # Distributivity over subtraction

Unfold subtraction with `sub_eq`, distribute with `Ring.left_distrib` /
`Ring.right_distrib`, pull out the sign with `mul_neg` / `neg_mul`, and fold `-`
back with `← sub_eq`.
-/

-- Left distributivity over subtraction.
theorem mul_sub {R : Type _} [Ring R] (a b c : R) : a * (b - c) = a * b - a * c := by
  sorry

-- Right distributivity over subtraction.
theorem sub_mul {R : Type _} [Ring R] (a b c : R) : (a - b) * c = a * c - b * c := by
  sorry

end Algebra
