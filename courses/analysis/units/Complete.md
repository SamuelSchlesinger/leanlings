# Approximate a sequence of reals by rationals

The earlier capstone concerned rational Cauchy sequences. Completeness now
concerns an arbitrary Cauchy sequence of **reals**. The bridge is to choose
a rational approximation to each term with an error tending to zero.

To pick one witness at every index `k` from a proof `∀ k, ∃ q, P k q`, package
the choice into a function using `Classical.choose` and `Classical.choose_spec`:

```lean
example {α : Type} {P : Nat → α → Prop} (h : ∀ k, ∃ q, P k q) :
    ∃ q : Nat → α, ∀ k, P k (q k) :=
  ⟨fun k => Classical.choose (h k), fun k => Classical.choose_spec (h k)⟩
```

This is a mathematical choice of approximations; it does not give an
executable numerical approximation algorithm for arbitrary reals.

The unit separates the proof into four lessons:

1. `approx` finds a rational close to a given real.
2. `approx_isCauchy` proves the rational approximations are Cauchy. Three
   errors contribute: two approximation errors and the distance between the
   original terms. Decide how to share the tolerance among them before
   writing any Lean.
3. `tendsto_of_approx` transfers a limit from the approximations to the
   original sequence. This time there are only two errors.
4. `complete` assembles those results with `cauchy_seq_converges`. No new
   epsilon estimate is needed in this last step.

For each estimate, write down the intermediate points in the triangle
inequality and the common threshold before starting. Notice how the roles of
the hypotheses differ: `approx_isCauchy` needs `x` to be Cauchy (three errors),
while `tendsto_of_approx` only needs a known limit for the approximations
(two errors).

On `MyReal`, the `MetricSpace` instance defines **`dist a b := |a - b|`**.
Goals and hypotheses phrased with `IsCauchySeq` or `Converges` display `dist`,
which is definitionally equal to `|·|`: writing `show |x k - L| < ofRat ε` (or
assigning `have hB : |x m - x n| < ofRat η := ...`) switches directly to
absolute values.

The approximation errors are measured in the reals, as `|x k - ofRat (q k)|`,
while the Cauchy condition on `q` is a statement about rationals. The
`ofRat` homomorphism lemmas move a rational goal into the reals, where the
bounds live.

## Toolkit

Unless prefixed with `MyRat.` or `Nat.`, lemmas below live in the `MyReal`
namespace (`open MyReal` drops the prefix):

- Tolerance sequence (`Real.Complete`):
  - `tolSeq k = 1/(k+1)` (`tolSeq : Nat → MyRat`)
  - `tolSeq_pos : 0 < tolSeq k`
  - `tolSeq_lt : 0 < ε → ∃ K, ∀ k, K ≤ k → tolSeq k < ε`
- `ofRat` preserves order, arithmetic, and absolute value:
  - `ofRat_lt : a < b → ofRat a < ofRat b`
  - `ofRat_lt_iff : ofRat a < ofRat b ↔ a < b`
  - `ofRat_abs : ofRat |a| = |ofRat a|`
  - `ofRat_sub : ofRat (a - b) = ofRat a - ofRat b`
  - `ofRat_add : ofRat (a + b) = ofRat a + ofRat b`
- Real estimates:
  - `MyReal.abs_sub_le : |x - z| ≤ |x - y| + |y - z|`
  - `MyReal.abs_sub_comm : |x - y| = |y - x|`
  - `MyReal.add_le_add_left (c : MyReal) : a ≤ b → c + a ≤ c + b`
  - `MyReal.add_lt_add : a < b → c < d → a + c < b + d`
  - `MyReal.lt_trans : x < y → y < z → x < z`
- From `Capstone`:
  - `cauchy_seq_converges f hf : Tendsto (fun k => ofRat (f k)) (mk f hf)`
- From earlier units (`Rat` and `Cauchy`):
  - `MyRat.exists_half : 0 < q → ∃ h, 0 < h ∧ h + h = q`
  - `MyRat.add_comm : x + y = y + x`, `MyRat.add_assoc : x + y + z = x + (y + z)`
  - Thresholds: `Nat.max`, `Nat.le_max_left`, `Nat.le_max_right`, `Nat.le_trans`,
    `Nat.le_refl`
- Choice:
  - `Classical.choose h` extracts a witness from `h : ∃ q, P q`
  - `Classical.choose_spec h` proves `P (Classical.choose h)`
