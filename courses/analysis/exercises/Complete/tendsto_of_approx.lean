import Complete.approx_isCauchy

namespace Analysis
open MyReal

/- Transfer a limit back to the original sequence.

Suppose the rational approximations, embedded in the reals, converge to
`L`. Show that `x` converges to the same `L`. Unlike `approx_isCauchy`, this
two-piece estimate uses only the approximation bounds and the known limit,
not the Cauchy hypothesis on `x` (`dist a b` equals `|a - b|`). -/
theorem MyReal.tendsto_of_approx {x : ℕ → MyReal} {q : ℕ → MyRat} {L : MyReal}
    (hqspec : ∀ k, |x k - ofRat (q k)| < ofRat (tolSeq k))
    (hq : Tendsto (fun k => ofRat (q k)) L) : Converges x L := by
  sorry

end Analysis
