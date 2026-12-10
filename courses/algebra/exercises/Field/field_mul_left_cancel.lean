import Field.mul_self_eq_zero

namespace Algebra

/- # Guarded left cancellation in a field

Bookend to `Group/mul_left_cancel`: the same proof works in a field once you
carry the guard `ha : a ≠ 0`. Without `ha`, `a = 0` gives `0 * 0 = 0 * 1` yet
`0 ≠ 1`.
-/
theorem field_mul_left_cancel {F : Type _} [Field F] (a b c : F) (ha : a ≠ 0) (h : a * b = a * c) : b = c := by
  sorry

end Algebra
