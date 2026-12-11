import Real.add_laws

namespace Analysis
open MyReal

/- Multiplicative and distributive laws for ℝ. Prove `mul_comm`, `mul_assoc`,
`one_mul`, and `left_distrib` on Cauchy-sequence representatives, and derive
`mul_one` from earlier real laws without quotient induction. -/

/- Commutativity of `*` on ℝ. -/
theorem MyReal.mul_comm (x y : MyReal) : x * y = y * x := by
  sorry

/- Associativity of `*` on ℝ. -/
theorem MyReal.mul_assoc (x y z : MyReal) : x * y * z = x * (y * z) := by
  sorry

/- `1 * x = x`. -/
theorem MyReal.one_mul (x : MyReal) : 1 * x = x := by
  sorry

/- `x * 1 = x`, from earlier real laws without quotient induction. -/
theorem MyReal.mul_one (x : MyReal) : x * 1 = x := by
  sorry

/- Distributivity on ℝ. -/
theorem MyReal.left_distrib (x y z : MyReal) : x * (y + z) = x * y + x * z := by
  sorry

end Analysis
