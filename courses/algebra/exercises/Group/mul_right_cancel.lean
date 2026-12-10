import Group.mul_left_cancel

namespace Algebra

/- # Right cancellation

Because a group need not be commutative, canceling a shared *right* factor `c`
must be proved separately from `mul_left_cancel`.
-/
theorem mul_right_cancel {G : Type _} [Group G] (a b c : G) (h : a * c = b * c) : a = b := by
  sorry

end Algebra
