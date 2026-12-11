import Rat.Quotient

namespace Analysis

theorem PreRat.add_resp {a b c d : PreRat} (hac : PreRat.r a c) (hbd : PreRat.r b d) :
    PreRat.r (PreRat.add a b) (PreRat.add c d) := by
  simp only [PreRat.r, PreRat.add] at *; grind

theorem PreRat.mul_resp {a b c d : PreRat} (hac : PreRat.r a c) (hbd : PreRat.r b d) :
    PreRat.r (PreRat.mul a b) (PreRat.mul c d) := by
  simp only [PreRat.r, PreRat.mul] at *; grind

theorem PreRat.neg_resp {a b : PreRat} (hab : PreRat.r a b) :
    PreRat.r (PreRat.neg a) (PreRat.neg b) := by
  simp only [PreRat.r, PreRat.neg] at *; grind

end Analysis
