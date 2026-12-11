import Semigroup.assoc_basics

namespace Algebra

/- # Compound factors and deeper reassociation

A compound product like `a * b` or `b * c` counts as a single input to
`mul_assoc`. Use that to flatten pairs, normalize five factors, and pull mixed
groupings rightward without changing factor order.
-/

-- Treat `a * b` as one factor in a reverse associativity step.
theorem reassoc_pair {α : Type _} [Semigroup α] (a b c d : α) : a * b * (c * d) = a * b * c * d := by
  sorry

-- Normalize five left-associated factors to the right.
theorem reassoc5 {α : Type _} [Semigroup α] (a b c d e : α) : a * b * c * d * e = a * (b * (c * (d * e))) := by
  sorry

-- Reassociate the outer product first, then the inner `b * c`.
theorem reassoc_mixed {α : Type _} [Semigroup α] (a b c d : α) : a * (b * c) * d = a * (b * (c * d)) := by
  sorry

end Algebra
