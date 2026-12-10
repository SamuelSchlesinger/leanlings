import Ring.zero_mul

namespace Algebra

/- # Zero absorbs multiplication on the right

Same idea as `zero_mul`, now with `a` on the left (multiplication need not
commute in a ring, so we cannot just swap factors).
-/
theorem mul_zero {R : Type _} [Ring R] (a : R) : a * 0 = 0 := by
  sorry

end Algebra
