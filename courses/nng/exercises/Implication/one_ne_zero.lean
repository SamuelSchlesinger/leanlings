-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import Implication.zero_ne_one

namespace MyNat

/-
We know `zero_ne_succ n` is a proof of `0 = succ n → False` -- but what
if we have an equality or inequality the wrong way around?

To flip a goal of the form `a = b` or `a ≠ b`, use the `symm` tactic.
To reverse a hypothesis `h : a = b` inline, write `h.symm : b = a`
(and `Ne.symm` reverses a proof of `a ≠ b`, such as `zero_ne_one`).
-/
/-- $1\neq0$. -/
theorem one_ne_zero : (1 : ℕ) ≠ 0 := by
  sorry

end MyNat
