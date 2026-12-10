-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import AdvAddition.add_left_eq_zero

namespace MyNat

/-
`a ≤ b` is *notation* for `∃ c, b = a + c`. This "backwards E"
means "there exists". So `a ≤ b` means that there exists
a number `c` such that `b = a + c`. This definition works
because there are no negative numbers in this game.

To prove an existence statement, supply a witness and its evidence with
`refine ⟨c, ?_⟩` (type `⟨` and `⟩` with `\<` and `\>`). Lean then asks you to
prove the equality for that choice of `c`. Which gap takes `x` to itself?
-/
/-- If $x$ is a number, then $x \le x$. -/
theorem le_refl (x : ℕ) : x ≤ x := by
  sorry

end MyNat
