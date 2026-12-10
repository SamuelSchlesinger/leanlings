import Field.mul_inv_cancel

namespace Algebra

/- # The inverse of `1` in a field

Compare with `inv_one` in `Group`: here you must first justify the side
condition `(1 : F) ≠ 0` from `Field.zero_ne_one`. Remember the type annotation
`(1 : F)` when passing `1` to `mul_inv_cancel`.
-/
theorem field_inv_one {F : Type _} [Field F] : (1 : F)⁻¹ = 1 := by
  sorry

end Algebra
