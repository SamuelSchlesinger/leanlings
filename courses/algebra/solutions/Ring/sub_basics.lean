import Ring.mul_add_mul

namespace Algebra

theorem sub_self {R : Type _} [Ring R] (a : R) : a - a = 0 := by
  rw [sub_eq, add_neg_cancel]

theorem sub_zero {R : Type _} [Ring R] (a : R) : a - 0 = a := by
  rw [sub_eq, neg_zero, Ring.add_zero]

end Algebra
