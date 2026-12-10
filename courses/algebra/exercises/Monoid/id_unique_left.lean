/- # Uniqueness of a left identity

A **monoid** adds a two-sided identity `1` to `Semigroup`, exported unqualified:

  `one_mul : ∀ a : M, 1 * a = a`
  `mul_one : ∀ a : M, a * 1 = a`

If `e` acts as a left identity for every `a`, it must equal `1`. No inverses
or commutativity are needed: instantiate `h` at the right element.
-/
import Semigroup.reassoc_mixed

namespace Algebra

theorem id_unique_left {M : Type _} [Monoid M] (e : M) (h : ∀ a, e * a = a) : e = 1 := by
  sorry

end Algebra
