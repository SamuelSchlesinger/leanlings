-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import Tutorial.succ_eq_add_one

namespace MyNat

/-
Good luck!

Remember you have the numeral lemmas `one_eq_succ_zero`, `two_eq_succ_one`,
`three_eq_succ_two`, and `four_eq_succ_three`, plus `add_zero` and `add_succ`.

One last hint. If `h : X = Y` then `rw [h]` will change *all* `X`s into `Y`s.
If you only want to change one of them, say the 3rd one, then use
`rewrite (config := { occs := .pos [3] }) [h]`.
-/
/- `2 + 2 = 4`. -/
theorem exercise_tutorial_twoaddtwo : (2 : ℕ) + 2 = 4 := by
  sorry

end MyNat
