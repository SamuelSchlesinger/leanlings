import Ring.mul_neg

namespace Algebra

/- # Double negation

The additive mirror of `inv_inv`: both `- -a` and `a` cancel `-a`.
-/
theorem neg_neg {R : Type _} [Ring R] (a : R) : - -a = a := by
  sorry

end Algebra
