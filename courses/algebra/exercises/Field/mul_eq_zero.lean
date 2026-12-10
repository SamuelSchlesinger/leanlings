import Field.mul_ne_zero

namespace Algebra

/- # Zero-product property

Contrapositive of `mul_ne_zero`: if `a * b = 0`, at least one factor is `0`.
An abstract field has no decidable equality, so use classical excluded middle:

  `cases Classical.em (a = 0) with | inl ha => ... | inr ha => ...`

(`by_cases ha : a = 0` also works.) Splitting a second time lets you apply
`mul_ne_zero` directly, or cancel `a` via `inv_mul_cancel a ha`.
-/

-- If a product is zero, at least one factor is zero.
theorem mul_eq_zero {F : Type _} [Field F] (a b : F) (h : a * b = 0) : a = 0 ∨ b = 0 := by
  sorry

-- No nonzero nilpotents of degree 2: split `mul_eq_zero a a h`.
theorem mul_self_eq_zero {F : Type _} [Field F] (a : F) (h : a * a = 0) : a = 0 := by
  sorry

end Algebra
