import RatOrder.trans

namespace Analysis
open MyRat

/- Compatibility of the order on ℚ with `+` and `*`. -/

/- Adding a constant on the left preserves `<`. After clearing denominators
the two sides share a term; separate it from the part that is the
hypothesis scaled by a positive factor. -/
theorem MyRat.add_lt_add_left {y z : MyRat} (x : MyRat) (h : y < z) : x + y < x + z := by
  sorry

/- The `≤` version of `add_lt_add_left`. -/
theorem MyRat.add_le_add_left {y z : MyRat} (x : MyRat) (h : y ≤ z) : x + y ≤ x + z := by
  sorry

/- The product of two positive rationals is positive. Note what `0 < mk a b hb`
says about `a`. -/
theorem MyRat.mul_pos {x y : MyRat} (hx : 0 < x) (hy : 0 < y) : 0 < x * y := by
  sorry

end Analysis
