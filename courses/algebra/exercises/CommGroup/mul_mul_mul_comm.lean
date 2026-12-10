import CommGroup.inv_comm

namespace Algebra

/- # Interchange the middle factors

The classic four-factor exchange: swap `b` and `c`. You can do it straight
from `mul_assoc` and `CommGroup.mul_comm`, or reuse `mul_left_comm` to save
a few rewrites.
-/
theorem mul_mul_mul_comm {G : Type _} [CommGroup G] (a b c d : G) : a * b * (c * d) = a * c * (b * d) := by
  sorry

end Algebra
