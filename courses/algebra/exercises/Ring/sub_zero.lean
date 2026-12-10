import Ring.sub_self

namespace Algebra

/- # Subtracting zero

Unfold `sub_eq` and simplify using `neg_zero`.
-/
theorem sub_zero {R : Type _} [Ring R] (a : R) : a - 0 = a := by
  sorry

end Algebra
