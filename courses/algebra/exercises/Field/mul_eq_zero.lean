import Field.mul_ne_zero

namespace Algebra

/- # Zero-product property

Contrapositive of `mul_ne_zero`: if `a * b = 0`, at least one factor is `0`.
An abstract field has no decidable equality, so use classical excluded middle:

  `cases Classical.em (a = 0) with | inl ha => ... | inr ha => ...`

(The `by_cases ha : a = 0` tactic also works.) Splitting a second time lets you
apply `mul_ne_zero` directly, or invert `a` with `inv_mul_cancel a ha`.
-/
theorem mul_eq_zero {F : Type _} [Field F] (a b : F) (h : a * b = 0) : a = 0 ∨ b = 0 := by
  sorry

end Algebra
