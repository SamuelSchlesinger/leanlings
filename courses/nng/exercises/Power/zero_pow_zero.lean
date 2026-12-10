-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import Multiplication.mul_assoc

namespace MyNat

/-
Mathematicians sometimes debate what `0 ^ 0` is;
the answer depends, of course, on your definitions. In this
game, `0 ^ 0 = 1`. See if you can prove it.

You now have the two power axioms available:

* `pow_zero m : m ^ 0 = 1`
* `pow_succ m n : m ^ succ n = m ^ n * m`
-/
/-- `0 ^ 0 = 1`. -/
theorem zero_pow_zero : (0 : ℕ) ^ 0 = 1 := by
  sorry

end MyNat
