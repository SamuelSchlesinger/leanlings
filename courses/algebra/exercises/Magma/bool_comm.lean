import Magma.bool_and

namespace Algebra

/- # Commutativity on a finite operation

A general magma need not be commutative, but Boolean conjunction is. Check
all four pairs of values (by case split or `decide`).
-/
theorem bool_comm : ∀ a b : Bool, a * b = b * a := by
  sorry

end Algebra
