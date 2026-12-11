import Ring.neg_unique

namespace Algebra

/- # Zero absorbs multiplication

The `Ring` axioms never assume `0 * a = 0` or `a * 0 = 0`! Both are forced by
distributivity and additive cancellation (start from `0 + 0 = 0`). Because ring
multiplication need not commute, prove the two sides separately.
-/

-- Multiply `0 + 0 = 0` on the right by `a` using `Ring.right_distrib`.
theorem zero_mul {R : Type _} [Ring R] (a : R) : 0 * a = 0 := by
  sorry

-- Mirror on the right using `Ring.left_distrib`.
theorem mul_zero {R : Type _} [Ring R] (a : R) : a * 0 = 0 := by
  sorry

end Algebra
