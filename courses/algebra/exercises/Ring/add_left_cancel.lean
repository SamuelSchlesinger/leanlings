import Ring.add_neg_cancel

namespace Algebra

/- # Additive left cancellation

The additive mirror of `mul_left_cancel`. Remember to use the qualified
`Ring.*` axioms (`Ring.add_assoc`, `Ring.zero_add`, `Ring.neg_add_cancel`).
-/
theorem add_left_cancel {R : Type _} [Ring R] (a b c : R) (h : a + b = a + c) : b = c := by
  sorry

end Algebra
