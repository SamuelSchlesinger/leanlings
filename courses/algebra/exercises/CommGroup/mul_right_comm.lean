import CommGroup.mul_left_comm

namespace Algebra

/- # Swapping the last two factors

The mirror of `mul_left_comm`: swap `b` and `c` inside `a * b * c`.
-/
theorem mul_right_comm {G : Type _} [CommGroup G] (a b c : G) : a * b * c = a * c * b := by
  sorry

end Algebra
