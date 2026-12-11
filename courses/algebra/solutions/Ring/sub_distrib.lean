import Ring.sub_basics

namespace Algebra

theorem mul_sub {R : Type _} [Ring R] (a b c : R) : a * (b - c) = a * b - a * c := by
  rw [sub_eq, Ring.left_distrib, mul_neg, ← sub_eq]

theorem sub_mul {R : Type _} [Ring R] (a b c : R) : (a - b) * c = a * c - b * c := by
  rw [sub_eq, Ring.right_distrib, neg_mul, ← sub_eq]

end Algebra
