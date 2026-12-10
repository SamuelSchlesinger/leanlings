import Division.one_div

namespace Algebra

/- # Division undoes right multiplication

`*` and `/` both associate to the left, so `a * b / b` parses as `(a * b) / b`.
After `div_eq`, you can reuse `mul_inv_cancel_right` from `Group`.
-/
theorem mul_div_cancel {G : Type _} [Group G] (a b : G) : a * b / b = a := by
  sorry

end Algebra
