import Semigroup.reassoc_pair

namespace Algebra

theorem assoc_symm {α : Type _} [Semigroup α] (a b c : α) : a * (b * c) = a * b * c := by
  rw [← mul_assoc]

end Algebra
