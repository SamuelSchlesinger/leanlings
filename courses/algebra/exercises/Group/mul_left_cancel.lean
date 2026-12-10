import Group.inv_one

namespace Algebra

/- # Left cancellation

In a monoid, `a * b = a * c` does *not* imply `b = c` (for example `0 * 1 = 0 * 2`
in `Nat`, or `false && x = false && y` in `Bool`). In a group every action is
reversible, so a shared left factor cancels.

A `calc` chain lets you turn `b` into `c` using `h` along the way.
-/
theorem mul_left_cancel {G : Type _} [Group G] (a b c : G) (h : a * b = a * c) : b = c := by
  sorry

end Algebra
