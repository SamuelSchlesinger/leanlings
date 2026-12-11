import Ring.add_cancel

namespace Algebra

/- # Negation and additive inverse uniqueness

Replay the additive mirrors of `inv_one`, `inv_inv`, `inv_eq_of_mul_eq_one`,
and `mul_inv_rev`. Remember to annotate `(0 : R)` when specializing
`Ring.neg_add_cancel` to zero. Having `neg_eq_of_add_eq_zero` ready right now
makes the multiplicative sign rules in `Ring/neg_mul.lean` concise too.
-/

-- Additive mirror of `inv_one`.
theorem neg_zero {R : Type _} [Ring R] : -(0 : R) = 0 := by
  sorry

-- Additive mirror of `inv_inv`: both `- -a` and `a` cancel `-a`.
theorem neg_neg {R : Type _} [Ring R] (a : R) : - -a = a := by
  sorry

-- Uniqueness of additive inverses: if `a + b = 0`, then `-a = b`.
theorem neg_eq_of_add_eq_zero {R : Type _} [Ring R] (a b : R) (h : a + b = 0) : -a = b := by
  sorry

-- Negating a sum, mimicking `mul_inv_rev` via `neg_eq_of_add_eq_zero`.
theorem neg_add {R : Type _} [Ring R] (a b : R) : -(a + b) = -b + -a := by
  sorry

end Algebra
