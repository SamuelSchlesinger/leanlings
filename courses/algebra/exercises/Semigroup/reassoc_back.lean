import Semigroup.reassoc

namespace Algebra

/- # Shifting parentheses left

The reverse of `reassoc`. Rewriting backwards with `rw [← mul_assoc]` turns
`x * (y * z)` into `x * y * z`.
-/
theorem reassoc_back {α : Type _} [Semigroup α] (a b c d : α) : a * (b * (c * d)) = a * b * c * d := by
  sorry

end Algebra
