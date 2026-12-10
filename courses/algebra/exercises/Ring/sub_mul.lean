import Ring.mul_sub

namespace Algebra

/- # Right distributivity over subtraction

Right-hand mirror of `mul_sub`: use `sub_eq`, `Ring.right_distrib`, and
`neg_mul`.
-/
theorem sub_mul {R : Type _} [Ring R] (a b c : R) : (a - b) * c = a * c - b * c := by
  sorry

end Algebra
