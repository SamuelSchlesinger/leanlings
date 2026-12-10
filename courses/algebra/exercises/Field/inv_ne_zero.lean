import Field.field_inv_one

namespace Algebra

/- # The inverse of a nonzero element is nonzero

If `a ≠ 0`, then `a⁻¹ ≠ 0`. In Lean, `P ≠ Q` means `P = Q → False`, so `intro h`
assumes `a⁻¹ = 0` and asks for a contradiction (`Field.zero_ne_one` says
`(0 : F) = 1 → False`).
-/
theorem inv_ne_zero {F : Type _} [Field F] (a : F) (ha : a ≠ 0) : a⁻¹ ≠ 0 := by
  sorry

end Algebra
