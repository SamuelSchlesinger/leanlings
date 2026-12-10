-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import Implication.apply

namespace MyNat

/-
If `h : succ a = succ b`, then `succ_inj h : a = b`.
Lean infers the two numbers from the type of `h`.

Peano had this theorem as an axiom, but in Algorithm World
we will explore its proof using a predecessor function. The foundation
already proves it for our inductive `MyNat`. Here, use `succ_inj`
to prove `x + 1 = 4 → x = 3` by rewriting `h` (remember `four_eq_succ_three`
and `succ_eq_add_one`) until `succ_inj` applies.
-/
/- If `x + 1 = 4` then `x = 3`. -/
theorem exercise_implication_succ_inj (x : ℕ) (h : x + 1 = 4) : x = 3 := by
  sorry

end MyNat
