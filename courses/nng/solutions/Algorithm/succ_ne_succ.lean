-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import Algorithm.succ_ne_zero

namespace MyNat

/-- If $m \neq n$ then $\operatorname{succ}(m) \neq \operatorname{succ}(n)$. -/
theorem succ_ne_succ (m n : ℕ) (h : m ≠ n) : succ m ≠ succ n := by
  intro hs
  exact h (succ_inj hs)

end MyNat
