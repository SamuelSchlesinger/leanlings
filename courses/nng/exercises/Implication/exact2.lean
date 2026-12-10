-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import Implication.exact

namespace MyNat

/-
If the goal is not *exactly* a hypothesis, we can rewrite inside the hypothesis
itself. Appending `at h` tells `rw` or `rewrite` to change `h` instead of the
goal, for example `rw [lemma] at h`.
-/
/- Assuming `0 + x = (0 + y) + 2`, we have `x = y + 2`. -/
theorem exercise_implication_exact2 (x y : ℕ) (h : 0 + x = 0 + y + 2) : x = y + 2 := by
  sorry

end MyNat
