import Monoid.one_idempotent

namespace Algebra

/- # What is `(1 : Bool)`?

In `AlgebraLib/Prelude.lean`, the identity for Boolean conjunction (`&&`) is
`true`. Here `1` names that identity, not a number.
-/
theorem bool_one : (1 : Bool) = true := by
  sorry

end Algebra
