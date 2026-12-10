/- # Associativity moves parentheses

A **semigroup** is a magma with one axiom, exported unqualified into `Algebra`:

  `mul_assoc : ∀ a b c : α, a * b * c = a * (b * c)`

Multiplication associates to the left, so `a * b * c * d` means `((a * b) * c) * d`.
Shift all the parentheses to the right using `mul_assoc` (note that `a * b` can
act as a single factor in `mul_assoc`).
-/
import Magma.bool_assoc

namespace Algebra

theorem reassoc {α : Type _} [Semigroup α] (a b c d : α) : a * b * c * d = a * (b * (c * d)) := by
  sorry

end Algebra
