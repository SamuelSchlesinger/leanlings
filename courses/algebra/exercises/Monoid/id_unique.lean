import Monoid.identity_laws

namespace Algebra

/- # Uniqueness of the identity

Even a *one-sided* candidate identity `e` must equal `1`. No inverses or
commutativity are needed: instantiate the universal hypothesis `h` at the
right element of `M` so you can simplify both `e` and `1` together.
-/

-- Any left identity equals `1`.
theorem id_unique_left {M : Type _} [Monoid M] (e : M) (h : ∀ a, e * a = a) : e = 1 := by
  sorry

-- Any right identity equals `1`.
theorem id_unique_right {M : Type _} [Monoid M] (e : M) (h : ∀ a, a * e = a) : e = 1 := by
  sorry

end Algebra
