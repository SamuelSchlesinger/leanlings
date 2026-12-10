import Ring.neg_add

namespace Algebra

/- # Subtracting an element from itself

Subtraction in `AlgebraLib` is shorthand via `sub_eq : a - b = a + -b`. Unfold
and cancel.
-/
theorem sub_self {R : Type _} [Ring R] (a : R) : a - a = 0 := by
  sorry

end Algebra
