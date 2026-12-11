/- # One operation, no laws

A **magma** is a type with a binary operation `*` and no axioms. On `Bool`,
`AlgebraLib/Prelude.lean` defines `a * b` as `a && b`.

Warm up on this finite operation before proving laws for arbitrary structures:
`rfl` checks concrete computation, and `decide` (or `cases`) checks every case
in the truth table (`4` pairs for `bool_comm`, `8` triples for `bool_assoc`).
-/
import AlgebraLib.Prelude

namespace Algebra

-- Evaluate a concrete product by computation.
theorem bool_and : (true * false : Bool) = false := by
  sorry

-- Commutativity holds across all four `Bool` pairs.
theorem bool_comm : ∀ a b : Bool, a * b = b * a := by
  sorry

-- Associativity holds across all eight `Bool` triples.
theorem bool_assoc : ∀ a b c : Bool, a * b * c = a * (b * c) := by
  sorry

end Algebra
