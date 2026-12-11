import Real.mul_laws

namespace Analysis
open MyReal

/- The embedding `ℚ ↪ ℝ` is a ring homomorphism: it maps both `+` and `*`
via constant sequences. -/

/- `ofRat` preserves `+`. -/
theorem MyReal.ofRat_add (a b : MyRat) : ofRat (a + b) = ofRat a + ofRat b := by
  sorry

/- `ofRat` preserves `*`. -/
theorem MyReal.ofRat_mul (a b : MyRat) : ofRat (a * b) = ofRat a * ofRat b := by
  sorry

end Analysis
