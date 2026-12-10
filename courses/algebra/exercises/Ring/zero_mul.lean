import Ring.add_right_cancel

namespace Algebra

/- # Zero absorbs multiplication on the left

The `Ring` axioms never assume `0 * a = 0`! It is forced by distributivity and
additive cancellation. Look at how `0 + 0 = 0` behaves when multiplied by `a`.
-/
theorem zero_mul {R : Type _} [Ring R] (a : R) : 0 * a = 0 := by
  sorry

end Algebra
