-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import Algorithm.add_algo1

namespace MyNat

/- If `a`, `b`, ..., `h` are arbitrary natural numbers, we have
`(d + f) + (h + (a + c)) + (g + e + b) = a + b + c + d + e + f + g + h`. -/
theorem exercise_algorithm_add_algo2 (a b c d e f g h : ℕ) :
    (d + f) + (h + (a + c)) + (g + e + b) = a + b + c + d + e + f + g + h := by
  simp only [add_left_comm, add_comm]

end MyNat
