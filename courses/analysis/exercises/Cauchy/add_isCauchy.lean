import Cauchy.const_isCauchy

namespace Analysis
open MyRat

/- The sum of two Cauchy sequences is Cauchy. Split the tolerance into halves:
each summand gets half, and the common threshold must serve both. -/
theorem add_isCauchy {f g : ℕ → MyRat} (hf : IsCauchy f) (hg : IsCauchy g) :
    IsCauchy (fun n => f n + g n) := by
  sorry

end Analysis
