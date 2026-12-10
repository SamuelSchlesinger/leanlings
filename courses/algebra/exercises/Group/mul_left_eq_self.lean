import Group.mul_right_eq_self

namespace Algebra

/- # Only `1` fixes `b` on the left

The left-factor mirror of `mul_right_eq_self`: if `a * b = b`, then `a = 1`.
-/
theorem mul_left_eq_self {G : Type _} [Group G] (a b : G) (h : a * b = b) : a = 1 := by
  sorry

end Algebra
