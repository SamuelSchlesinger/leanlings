/- # One operation, no laws

A magma is a type with a binary operation `*` and no axioms. On `Bool`,
`AlgebraLib/Prelude.lean` defines `a * b` as `a && b`.

Evaluate this concrete product by computation.
-/
import AlgebraLib.Prelude

namespace Algebra

theorem bool_and : (true * false : Bool) = false := by
  sorry

end Algebra
