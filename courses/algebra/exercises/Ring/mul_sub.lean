import Ring.sub_zero

namespace Algebra

/- # Left distributivity over subtraction

Unfold subtraction with `sub_eq` (either on both sides, or unfold the left
side and fold `-` back at the end with `← sub_eq`), distribute with
`Ring.left_distrib`, and pull out the sign with `mul_neg`.
-/
theorem mul_sub {R : Type _} [Ring R] (a b c : R) : a * (b - c) = a * b - a * c := by
  sorry

end Algebra
