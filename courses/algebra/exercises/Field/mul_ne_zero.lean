import Field.inv_ne_zero

namespace Algebra

/- # A field has no zero divisors

In a general commutative ring this fails: in `Z/6Z`, `2 * 3 = 0` even though
`2 ≠ 0` and `3 ≠ 0`. In a field, `a ≠ 0` gives you `a⁻¹` to invert `a * b = 0`.
-/
theorem mul_ne_zero {F : Type _} [Field F] (a b : F) (ha : a ≠ 0) (hb : b ≠ 0) : a * b ≠ 0 := by
  sorry

end Algebra
