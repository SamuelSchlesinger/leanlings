import RatOrder.add_order

namespace Analysis
open MyRat

theorem MyRat.abs_nonneg (x : MyRat) : 0 ≤ |x| := by
  induction x using ind with | _ a b hb =>
  rw [abs_mk, zero_def, le_mk]; omega

theorem MyRat.abs_neg (x : MyRat) : |(-x)| = |x| := by
  induction x using ind with | _ a b hb =>
  rw [neg_mk, abs_mk, abs_mk, mk_eq, Int.natAbs_neg]

theorem MyRat.abs_mul (x y : MyRat) : |x * y| = |x| * |y| := by
  induction x using ind with | _ a b hb =>
  induction y using ind with | _ c d hd =>
  rw [mul_mk, abs_mk, abs_mk, abs_mk, mul_mk, mk_eq, Int.natAbs_mul]
  push_cast; grind

end Analysis
