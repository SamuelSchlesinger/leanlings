/- # Shifting parentheses with `mul_assoc`

A **semigroup** is a magma with one axiom, exported unqualified into `Algebra`:

  `mul_assoc : ∀ a b c : α, a * b * c = a * (b * c)`

Multiplication associates to the left, so `a * b * c * d` means
`((a * b) * c) * d`. Use `rw [mul_assoc]` to shift parentheses to the right,
and `rw [← mul_assoc]` to shift them back to the left.
-/
import Magma.bool_magma

namespace Algebra

-- Reverse `mul_assoc` so right-associated products shift left.
theorem assoc_symm {α : Type _} [Semigroup α] (a b c : α) : a * (b * c) = a * b * c := by
  sorry

-- Push all parentheses on four factors to the right.
theorem reassoc {α : Type _} [Semigroup α] (a b c d : α) : a * b * c * d = a * (b * (c * d)) := by
  sorry

-- Pull all parentheses on four factors back to the left.
theorem reassoc_back {α : Type _} [Semigroup α] (a b c d : α) : a * (b * (c * d)) = a * b * c * d := by
  sorry

end Algebra
