import Ring.add_left_cancel

namespace Algebra

/- # Additive right cancellation

Because addition is commutative in a ring, you can either copy the `calc` proof
with `-c` on the right or commute the summands and reuse `add_left_cancel`.
-/
theorem add_right_cancel {R : Type _} [Ring R] (a b c : R) (h : a + c = b + c) : a = b := by
  sorry

end Algebra
