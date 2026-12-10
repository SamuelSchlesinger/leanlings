import Rat.Quotient

namespace Analysis

/- # WellDef world: building ℚ, step 2

You proved `r` is an equivalence, so `MyRat := Quotient PreRat.setoid` now
exists (given in `Rat.Quotient`, with `mk`, `mk_eq`, and `ind`).

To define `+`, `*`, `-`, `<`, `≤` on `MyRat`, each operation must respect `r`:
equivalent inputs give equivalent outputs. This exercise proves that for the
three arithmetic operations on representatives (`PreRat.add`, `PreRat.mul`,
`PreRat.neg`). The unit notes show the operations and the proof shape. -/

/- Addition respects `r`: if `a ≈ c` and `b ≈ d`, then `a + b ≈ c + d`. -/
theorem PreRat.add_resp {a b c d : PreRat} (hac : PreRat.r a c) (hbd : PreRat.r b d) :
    PreRat.r (PreRat.add a b) (PreRat.add c d) := by
  sorry

/- Multiplication respects `r`. -/
theorem PreRat.mul_resp {a b c d : PreRat} (hac : PreRat.r a c) (hbd : PreRat.r b d) :
    PreRat.r (PreRat.mul a b) (PreRat.mul c d) := by
  sorry

/- Negation respects `r`. It acts on a single fraction, so there is one
hypothesis. -/
theorem PreRat.neg_resp {a b : PreRat} (hab : PreRat.r a b) :
    PreRat.r (PreRat.neg a) (PreRat.neg b) := by
  sorry

end Analysis
