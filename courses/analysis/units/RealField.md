# Inverting a sequence needs a bound away from zero

A nonzero real may have negative representatives. The useful eventual bound
is on their **absolute values**: `q ≤ |f n|` for a fixed `q > 0` and all
sufficiently large `n`. That ensures those terms are nonzero.

```lean
import Real.Inv
open Analysis
example (q x : MyRat) (hq : 0 < q) (hx : q ≤ |x|) : x ≠ 0 := by
  exact MyRat.ne_zero_of_pos_abs hq hx
```

The infrastructure proves that the reciprocal sequence is Cauchy. Your task
is the inverse law. Past the threshold, the rational inverse law makes
`f n * (f n)⁻¹` equal to `1`, so the difference from the constant-one
sequence is zero.

The finitely many earlier terms do not affect equivalence of Cauchy
sequences. In the proof, choose a threshold after which all the needed
facts apply instead of trying to establish the inverse equation at every
index. Here is that eventual-equality shape on a general sequence (see also
the third example in `Real.md`):

```lean
import Real.Defs
open Analysis
example (f : Nat → MyRat) (hf : IsCauchy f) (N : Nat)
    (h : ∀ n, N ≤ n → f n = 1) : MyReal.mk f hf = 1 := by
  rw [MyReal.one_def]
  apply MyReal.eq_of_equiv
  intro ε hε
  refine ⟨N, fun n hn => ?_⟩
  simp only [constSeq]
  rw [h n hn, MyRat.sub_self, MyRat.abs_zero]
  exact hε
```

When the left sequence is a lambda such as `(fun n => f n * (f n)⁻¹)`, run
`dsimp only` (or use `show |f n * (f n)⁻¹ - constSeq 1 n| < ε`) and
`simp only [constSeq]` before rewriting `MyRat.mul_inv_cancel`; otherwise `rw`
cannot match inside the unreduced lambda.

## Toolkit

- `MyReal.mk_eq_zero_iff : mk f hf = 0 ↔ CauSeq.Null ⟨f, hf⟩`, where
  `CauSeq.Null` means the representative is `CauchyEquiv` to the zero sequence
- `CauSeq.apart : ¬ CauSeq.Null f → ∃ q, 0 < q ∧ ∃ N, ∀ n, N ≤ n → q ≤ |f.seq n|`
- `MyReal.inv_mk_of_not_null hnn : (mk f hf)⁻¹ = mk (fun n => (f n)⁻¹) _`
- `MyReal.mul_mk : mk f hf * mk g hg = mk (fun n => f n * g n) _` and
  `MyReal.one_def : (1 : MyReal) = mk (constSeq 1) _`
- `MyReal.eq_of_equiv : CauchyEquiv f g → mk f hf = mk g hg` reduces an
  equation of reals to an `ε-N` argument as in the `Cauchy` world
- `MyRat.ne_zero_of_pos_abs : 0 < q → q ≤ |a| → a ≠ 0`, and your own
  `MyRat.mul_inv_cancel : x ≠ 0 → x * x⁻¹ = 1`
- From `Cauchy.Defs`: `MyRat.sub_self : a - a = 0` and
  `MyRat.abs_zero : |(0 : MyRat)| = 0`
