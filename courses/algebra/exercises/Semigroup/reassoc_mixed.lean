import Semigroup.reassoc5

namespace Algebra

/- # Mixed grouping

`b * c` is already grouped, but `d` sits outside it. Reassociate the outer
product first, then the inner one.
-/
theorem reassoc_mixed {α : Type _} [Semigroup α] (a b c d : α) : a * (b * c) * d = a * (b * (c * d)) := by
  sorry

end Algebra
