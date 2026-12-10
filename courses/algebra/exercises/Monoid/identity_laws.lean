/- # The identity element `1`

A **monoid** adds a two-sided identity `1` to `Semigroup`, exported unqualified:

  `one_mul : ∀ a : M, 1 * a = a`
  `mul_one : ∀ a : M, a * 1 = a`

The symbol `1` names the neutral element of the operation, not necessarily the
number one: for `Bool` under `&&`, it is `true`. Note that `1` is always
idempotent (`1 * 1 = 1`), though a monoid can have other idempotents (like
`false` in `Bool`).
-/
import Semigroup.reassoc_deep

namespace Algebra

-- On `Bool` under `&&`, the identity element `1` is `true`.
theorem bool_one : (1 : Bool) = true := by
  sorry

-- In any monoid, the identity element is idempotent.
theorem one_idempotent {M : Type _} [Monoid M] : (1 : M) * 1 = 1 := by
  sorry

end Algebra
