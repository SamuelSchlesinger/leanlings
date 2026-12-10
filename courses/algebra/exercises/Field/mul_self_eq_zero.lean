import Field.mul_eq_zero

namespace Algebra

/- # No nonzero nilpotents of degree 2

Apply `mul_eq_zero` to `a * a = 0` and dispatch both branches with `cases`.
-/
theorem mul_self_eq_zero {F : Type _} [Field F] (a : F) (h : a * a = 0) : a = 0 := by
  sorry

end Algebra
