import Cauchy.neg_isCauchy

namespace Analysis
open MyRat

/- `CauchyEquiv` (difference tends to zero) is an equivalence relation; this
exercise and the next prove it. Reflexivity and symmetry need no tolerance
splitting. -/

/- Reflexivity of `CauchyEquiv`. -/
theorem equiv_refl (f : ℕ → MyRat) : CauchyEquiv f f := by
  sorry

/- Symmetry of `CauchyEquiv`. -/
theorem equiv_symm {f g : ℕ → MyRat} (h : CauchyEquiv f g) : CauchyEquiv g f := by
  sorry

end Analysis
