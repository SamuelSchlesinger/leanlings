import RatOrder.order_basics

namespace Analysis
open MyRat

/- Transitivity of `<` and `≤`. After clearing denominators the statements
are not linear, so `omega` alone cannot close them. Scale by positive
denominators, chain the integer inequalities, and cancel, as in `lt_imp`
and `le_imp`. -/

/- Transitivity of `<`. -/
theorem MyRat.lt_trans {x y z : MyRat} (hxy : x < y) (hyz : y < z) : x < z := by
  sorry

/- Transitivity of `≤`. -/
theorem MyRat.le_trans {x y z : MyRat} (hxy : x ≤ y) (hyz : y ≤ z) : x ≤ z := by
  sorry

end Analysis
