import CommGroup.comm_basics

namespace Algebra

theorem mul_left_comm {G : Type _} [CommGroup G] (a b c : G) : a * (b * c) = b * (a * c) := by
  rw [← mul_assoc, CommGroup.mul_comm a b, mul_assoc]

theorem mul_right_comm {G : Type _} [CommGroup G] (a b c : G) : a * b * c = a * c * b := by
  rw [mul_assoc, CommGroup.mul_comm b c, ← mul_assoc]

theorem mul_mul_mul_comm {G : Type _} [CommGroup G] (a b c d : G) : a * b * (c * d) = a * c * (b * d) := by
  rw [mul_assoc, mul_left_comm b c d, ← mul_assoc]

end Algebra
