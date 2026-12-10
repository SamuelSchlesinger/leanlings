import Metric.tendsto_const

namespace Analysis
open MyReal

/- Every convergent sequence is Cauchy. Split the tolerance in two and pass
between two late terms through the limit. -/
theorem Converges.isCauchySeq {X : Type _} [MetricSpace X] {x : ℕ → X} {L : X}
    (h : Converges x L) : IsCauchySeq x := by
  sorry

end Analysis
