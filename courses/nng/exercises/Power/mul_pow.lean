-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import Power.pow_add

namespace MyNat

/-
The music gets ever more dramatic, as we explore
the interplay between exponentiation and multiplication.

If you're having trouble exchanging the right `a * b`
because `rw [mul_comm]` swaps the wrong multiplication,
pass explicit arguments to target it (for example `rw [mul_comm b a]`).
-/
/-- For all naturals `a`, `b`, `n`, we have `(a * b) ^ n = a ^ n * b ^ n`. -/
theorem mul_pow
    (a b n : ℕ) : (a * b) ^ n = a ^ n * b ^ n := by
  sorry

end MyNat
