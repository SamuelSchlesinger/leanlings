import Magma.bool_magma

namespace Algebra

theorem assoc_symm {α : Type _} [Semigroup α] (a b c : α) : a * (b * c) = a * b * c := by
  rw [← mul_assoc]

theorem reassoc {α : Type _} [Semigroup α] (a b c d : α) : a * b * c * d = a * (b * (c * d)) := by
  rw [mul_assoc, mul_assoc]

theorem reassoc_back {α : Type _} [Semigroup α] (a b c d : α) : a * (b * (c * d)) = a * b * c * d := by
  rw [← mul_assoc, ← mul_assoc]

end Algebra
