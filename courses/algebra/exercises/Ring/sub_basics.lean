import Ring.mul_add_mul

namespace Algebra

/- # Subtraction notation in a ring

Subtraction in `AlgebraLib` is shorthand via `sub_eq : a - b = a + -b`. Unfold
with `sub_eq` and simplify using additive laws already in scope.
-/

-- Subtracting an element from itself gives `0`.
theorem sub_self {R : Type _} [Ring R] (a : R) : a - a = 0 := by
  sorry

-- Subtracting `0` leaves `a` unchanged.
theorem sub_zero {R : Type _} [Ring R] (a : R) : a - 0 = a := by
  sorry

end Algebra
