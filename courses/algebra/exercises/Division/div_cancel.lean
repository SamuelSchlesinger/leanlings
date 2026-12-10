import Division.div_basics

namespace Algebra

/- # Division and right multiplication cancel

`*` and `/` both associate to the left, so `a * b / b` parses as `(a * b) / b`
and `a / b * b` parses as `(a / b) * b`. Unfold with `div_eq` and reuse your
right-cancellation laws from `Group`.
-/

-- Division undoes right multiplication.
theorem mul_div_cancel {G : Type _} [Group G] (a b : G) : a * b / b = a := by
  sorry

-- Right multiplication undoes division.
theorem div_mul_cancel {G : Type _} [Group G] (a b : G) : a / b * b = a := by
  sorry

end Algebra
