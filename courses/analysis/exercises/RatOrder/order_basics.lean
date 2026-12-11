import Rat.mul_inv_cancel

namespace Analysis
open MyRat

/- # RatOrder world: order, absolute value, and the Archimedean property

The order on `MyRat` has its own computation lemmas, `lt_mk` and `le_mk`,
which turn an order goal on fractions into one on integers. The unit notes
list them, together with the integer facts this world needs.

Start with the three linear comparisons: irreflexivity of `<`, trichotomy,
and reflexivity of `≤`. Each reduces directly to an integer statement for
`omega`. -/

/- Irreflexivity of `<`. -/
theorem MyRat.lt_irrefl (x : MyRat) : ¬ x < x := by
  sorry

/- Trichotomy: any two rationals compare. -/
theorem MyRat.lt_trichotomy (x y : MyRat) : x < y ∨ x = y ∨ y < x := by
  sorry

/- Reflexivity of `≤`. -/
theorem MyRat.le_refl (x : MyRat) : x ≤ x := by
  sorry

end Analysis
