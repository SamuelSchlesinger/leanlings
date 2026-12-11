import Ring.zero_mul

namespace Algebra

theorem neg_mul {R : Type _} [Ring R] (a b : R) : -a * b = -(a * b) := by
  have h : a * b + -a * b = 0 := by
    rw [← Ring.right_distrib, add_neg_cancel, zero_mul]
  exact (neg_eq_of_add_eq_zero (a * b) (-a * b) h).symm

theorem mul_neg {R : Type _} [Ring R] (a b : R) : a * -b = -(a * b) := by
  have h : a * b + a * -b = 0 := by
    rw [← Ring.left_distrib, add_neg_cancel, mul_zero]
  exact (neg_eq_of_add_eq_zero (a * b) (a * -b) h).symm

end Algebra
