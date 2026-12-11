import Rat.add_laws

namespace Analysis
open MyRat

/- Multiplicative laws for ℚ: prove `mul_comm`, `mul_assoc`, `one_mul`, and
`mul_zero` via representatives, and derive `mul_one` from earlier laws without
reopening the quotient. -/

/- Commutativity of multiplication. -/
theorem MyRat.mul_comm (x y : MyRat) : x * y = y * x := by
  sorry

/- Associativity of multiplication. -/
theorem MyRat.mul_assoc (x y z : MyRat) : x * y * z = x * (y * z) := by
  sorry

/- `1 * x = x`. -/
theorem MyRat.one_mul (x : MyRat) : 1 * x = x := by
  sorry

/- `x * 1 = x`, from earlier laws without returning to representatives. -/
theorem MyRat.mul_one (x : MyRat) : x * 1 = x := by
  sorry

/- `x * 0 = 0`. -/
theorem MyRat.mul_zero (x : MyRat) : x * 0 = 0 := by
  sorry

end Analysis
