-- Adapted from the Natural Number Game (leanprover-community/NNG4), Apache-2.0.
-- Modified for leanlings; see courses/nng/NOTICE.
import AdvMultiplication.mul_eq_zero

namespace MyNat

/-- If `a ≠ 0` and `a * b = a * c`, then `b = c`. -/
theorem mul_left_cancel (a b c : ℕ) (ha : a ≠ 0) (h : a * b = a * c) : b = c := by
  induction b using MyNat.rec' generalizing c with
  | zero =>
    rewrite [mul_zero] at h
    rcases mul_eq_zero a c h.symm with h1 | h2
    · exact absurd h1 ha
    · rewrite [h2]
      rfl
  | succ d hd =>
    cases c using MyNat.casesOn' with
    | zero =>
      rewrite [mul_succ, mul_zero] at h
      have ha0 : a = 0 := add_left_eq_zero (a * d) a h
      exact absurd ha0 ha
    | succ e =>
      rewrite [mul_succ, mul_succ] at h
      have hmul : a * d = a * e := add_right_cancel (a * d) (a * e) a h
      have hde : d = e := hd e hmul
      rewrite [hde]
      rfl

end MyNat
