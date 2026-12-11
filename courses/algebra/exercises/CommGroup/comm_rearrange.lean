import CommGroup.comm_basics

namespace Algebra

/- # Rearranging commutative products

Reordering works with associativity: group the two factors you want to swap,
apply `CommGroup.mul_comm` with explicit arguments so `rw` hits the inner
product, then restore the parentheses.
-/

-- Swap the first two factors of a right-associated product.
theorem mul_left_comm {G : Type _} [CommGroup G] (a b c : G) : a * (b * c) = b * (a * c) := by
  sorry

-- Swap the last two factors of a left-associated product.
theorem mul_right_comm {G : Type _} [CommGroup G] (a b c : G) : a * b * c = a * c * b := by
  sorry

-- Interchange the middle two factors `b` and `c`.
theorem mul_mul_mul_comm {G : Type _} [CommGroup G] (a b c d : G) : a * b * (c * d) = a * c * (b * d) := by
  sorry

end Algebra
