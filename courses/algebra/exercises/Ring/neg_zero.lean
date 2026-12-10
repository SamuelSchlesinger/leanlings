import Ring.mul_add_mul

namespace Algebra

/- # Negating zero

The additive mirror of `inv_one`. Remember to annotate `(0 : R)` when
specializing `Ring.neg_add_cancel` to zero.
-/
theorem neg_zero {R : Type _} [Ring R] : -(0 : R) = 0 := by
  sorry

end Algebra
