-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import Power.pow_add

namespace MyNat

/-- For all naturals `a`, `b`, `n`, we have `(a * b) ^ n = a ^ n * b ^ n`. -/
theorem mul_pow
    (a b n : ℕ) : (a * b) ^ n = a ^ n * b ^ n := by
  induction n using MyNat.rec' with
  | zero =>
    rewrite [pow_zero, pow_zero, pow_zero, mul_one]
    rfl
  | succ d hd =>
    rewrite [pow_succ, pow_succ, pow_succ, hd]
    repeat rewrite [mul_assoc]
    rewrite [mul_comm a (b ^ d * b), mul_assoc, mul_comm b a]
    rfl

end MyNat
