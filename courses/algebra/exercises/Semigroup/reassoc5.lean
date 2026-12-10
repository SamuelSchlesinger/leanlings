import Semigroup.assoc_symm

namespace Algebra

/- # Five factors

Same pattern as `reassoc`, now normalizing five factors to the right.
-/
theorem reassoc5 {α : Type _} [Semigroup α] (a b c d e : α) : a * b * c * d * e = a * (b * (c * (d * e))) := by
  sorry

end Algebra
