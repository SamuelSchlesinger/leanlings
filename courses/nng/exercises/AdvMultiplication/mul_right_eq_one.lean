-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import AdvMultiplication.le_mul_right

namespace MyNat

/-
This level proves `x * y = 1 → x = 1`, the multiplicative analogue of Advanced Addition
World's `x + y = 0 → x = 0`. One strategy is to prove `x ≤ 1` and then apply `le_one`
from `≤` world. You can introduce intermediate steps with `have name : statement := by ...`.
-/
/-- If `x * y = 1`, then `x = 1`. -/
theorem mul_right_eq_one (x y : ℕ) (h : x * y = 1) : x = 1 := by
  sorry

end MyNat
