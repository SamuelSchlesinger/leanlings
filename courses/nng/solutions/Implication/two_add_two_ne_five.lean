-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import Implication.one_ne_zero

namespace MyNat

/- `2 + 2 ≠ 5`. -/
theorem exercise_implication_two_add_two_ne_five : succ (succ 0) + succ (succ 0) ≠ succ (succ (succ (succ (succ 0)))) := by
  intro h
  rewrite [add_succ, add_succ, add_zero] at h
  have h1 := succ_inj h
  have h2 := succ_inj h1
  have h3 := succ_inj h2
  have h4 := succ_inj h3
  exact zero_ne_succ 0 h4

end MyNat
