import Semigroup.reassoc_back

namespace Algebra

/- # A compound factor counts as one input

Treat `a * b` as a single element in `mul_assoc`: this is just one rewrite.
-/
theorem reassoc_pair {α : Type _} [Semigroup α] (a b c d : α) : a * b * (c * d) = a * b * c * d := by
  sorry

end Algebra
