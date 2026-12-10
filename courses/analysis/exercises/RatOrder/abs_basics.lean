import RatOrder.add_order

namespace Analysis
open MyRat

/- Basic properties of absolute value on ℚ. Its computation lemma `abs_mk`
is in the unit notes; the numerator becomes `a.natAbs`, cast from `Nat` to
`Int`. -/

/- Absolute value is nonnegative. -/
theorem MyRat.abs_nonneg (x : MyRat) : 0 ≤ |x| := by
  sorry

/- `|-x| = |x|`. -/
theorem MyRat.abs_neg (x : MyRat) : |(-x)| = |x| := by
  sorry

/- `|x * y| = |x| * |y|`. The integer fact you need is stated in `Nat`; move
it across the cast. -/
theorem MyRat.abs_mul (x y : MyRat) : |x * y| = |x| * |y| := by
  sorry

end Analysis
