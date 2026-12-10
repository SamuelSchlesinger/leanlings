import Ring.add_cancel

namespace Algebra

theorem neg_zero {R : Type _} [Ring R] : -(0 : R) = 0 := by
  have h := Ring.neg_add_cancel (0 : R)
  rw [Ring.add_zero] at h
  exact h

theorem neg_neg {R : Type _} [Ring R] (a : R) : - -a = a := by
  calc - -a = - -a + 0 := by rw [Ring.add_zero]
    _ = - -a + (-a + a) := by rw [Ring.neg_add_cancel]
    _ = - -a + -a + a := by rw [← Ring.add_assoc]
    _ = 0 + a := by rw [Ring.neg_add_cancel]
    _ = a := by rw [Ring.zero_add]

theorem neg_eq_of_add_eq_zero {R : Type _} [Ring R] (a b : R) (h : a + b = 0) : -a = b := by
  calc -a = -a + 0 := by rw [Ring.add_zero]
    _ = -a + (a + b) := by rw [h]
    _ = -a + a + b := by rw [← Ring.add_assoc]
    _ = 0 + b := by rw [Ring.neg_add_cancel]
    _ = b := by rw [Ring.zero_add]

theorem neg_add {R : Type _} [Ring R] (a b : R) : -(a + b) = -b + -a := by
  have key : (a + b) + (-b + -a) = 0 := by
    calc (a + b) + (-b + -a) = a + (b + (-b + -a)) := by rw [Ring.add_assoc]
      _ = a + (b + -b + -a) := by rw [← Ring.add_assoc b (-b) (-a)]
      _ = a + (0 + -a) := by rw [add_neg_cancel]
      _ = a + -a := by rw [Ring.zero_add]
      _ = 0 := by rw [add_neg_cancel]
  exact neg_eq_of_add_eq_zero (a + b) (-b + -a) key

end Algebra
