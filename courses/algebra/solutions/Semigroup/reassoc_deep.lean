import Semigroup.assoc_basics

namespace Algebra

theorem reassoc_pair {α : Type _} [Semigroup α] (a b c d : α) : a * b * (c * d) = a * b * c * d := by
  rw [← mul_assoc]

theorem reassoc5 {α : Type _} [Semigroup α] (a b c d e : α) : a * b * c * d * e = a * (b * (c * (d * e))) := by
  rw [mul_assoc, mul_assoc, mul_assoc]

theorem reassoc_mixed {α : Type _} [Semigroup α] (a b c d : α) : a * (b * c) * d = a * (b * (c * d)) := by
  rw [mul_assoc, mul_assoc]

end Algebra
