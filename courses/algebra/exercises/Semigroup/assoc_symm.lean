import Semigroup.reassoc_pair

namespace Algebra

/- # Reversing `mul_assoc`

Flip `mul_assoc` around using `rw [← mul_assoc]` or `(mul_assoc a b c).symm`.
-/
theorem assoc_symm {α : Type _} [Semigroup α] (a b c : α) : a * (b * c) = a * b * c := by
  sorry

end Algebra
