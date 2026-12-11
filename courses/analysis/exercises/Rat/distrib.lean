import Rat.mul_laws

namespace Analysis
open MyRat

/- Distributivity on ℚ. Prove `left_distrib` on representatives, then derive
`right_distrib` from `left_distrib` and `mul_comm`. -/

/- Left distributivity `x * (y + z) = x * y + x * z`. -/
theorem MyRat.left_distrib (x y z : MyRat) : x * (y + z) = x * y + x * z := by
  sorry

/- Right distributivity `(x + y) * z = x * z + y * z` follows from the left
law and commutativity. When the same law could rewrite several products,
give it explicit arguments so it selects the one you intend. -/
theorem MyRat.right_distrib (x y z : MyRat) : (x + y) * z = x * z + y * z := by
  sorry

end Analysis
