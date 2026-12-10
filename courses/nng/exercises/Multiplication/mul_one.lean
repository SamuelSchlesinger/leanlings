-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import Addition.add_right_comm

namespace MyNat

/-
We now have the two multiplication axioms available:

* `mul_zero a : a * 0 = 0`
* `mul_succ a b : a * succ b = a * b + a`

Right now these are the only facts we know about multiplication. Let's prove
nine more.

Let's start with a warm-up: no induction needed for this one,
because we know `1` is a successor.
-/
/-- For any natural number $m$, we have $ m \times 1 = m$. -/
theorem mul_one (m : ℕ) : m * 1 = m := by
  sorry

end MyNat
