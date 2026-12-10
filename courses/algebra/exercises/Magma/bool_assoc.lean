import Magma.bool_comm

namespace Algebra

/- # Associativity on `Bool`

Unlike `bool_comm`, associativity keeps factor order fixed and moves only the
parentheses. Only eight triples to check.
-/
theorem bool_assoc : ∀ a b c : Bool, a * b * c = a * (b * c) := by
  sorry

end Algebra
