-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import Multiplication.mul_add

namespace MyNat

/-- Multiplication distributes over addition on the right.
In other words, for all natural numbers `a`, `b` and `c`, we have
`(a + b) * c = a * c + b * c`. -/
theorem add_mul
    (a b c : ℕ) : (a + b) * c = a * c + b * c := by
  rewrite [mul_comm, mul_add]
  repeat rewrite [mul_comm c]
  rfl

end MyNat
