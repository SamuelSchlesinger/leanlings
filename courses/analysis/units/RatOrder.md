# Keep track of signs when clearing denominators

Since denominators are positive, comparison of fractions agrees with
comparison after cross-multiplication.

```lean
import Rat.Ops
open Analysis
example : MyRat.mk 1 2 (by decide) < MyRat.mk 3 4 (by decide) := by
  rw [MyRat.lt_mk]
  decide
```

`omega` handles linear integer consequences. It does not by itself justify
scaling an inequality by an unknown positive denominator. Supply a
multiplication inequality lemma with a positivity proof, and use `grind` for
the polynomial rearrangements. Transitivity and the compatibility of order with
addition are not linear after clearing denominators; they need the same
scale-and-cancel argument as the well-definedness proofs. Here is the pattern
on a fact that is not one of the exercises: multiplying both sides of `x < y`
by `z` when `z` has a positive numerator `e > 0`:

```lean
import Rat.Ops
open Analysis
example (x y : MyRat) (h : x < y) (e f : Int) (he : 0 < e) (hf : 0 < f) :
    x * MyRat.mk e f hf < y * MyRat.mk e f hf := by
  induction x using MyRat.ind with | _ a b hb =>
  induction y using MyRat.ind with | _ c d hd =>
  rw [MyRat.lt_mk] at h
  rw [MyRat.mul_mk, MyRat.mul_mk, MyRat.lt_mk]
  have scaled := Int.mul_lt_mul_of_pos_right h (Int.mul_pos he hf)
  have e1 : a * d * (e * f) = a * e * (d * f) := by grind
  have e2 : c * b * (e * f) = c * e * (b * f) := by grind
  rw [e1, e2] at scaled
  exact scaled
```

Absolute value also introduces a type boundary: `a.natAbs` has type `Nat`,
even when `a` has type `Int`. Writing `(a.natAbs : Int)` embeds that natural
number into the integers; Lean may display the cast with `↑`.

```lean
import AnalysisLib.Prelude
example (m n : Nat) (h : m ≤ n) : (m : Int) ≤ (n : Int) := by
  exact_mod_cast h

example (m n : Nat) : ((m * n : Nat) : Int) = (m : Int) * (n : Int) := by
  push_cast
  rfl
```

`exact_mod_cast h` transports evidence across these casts. `push_cast`
rewrites a cast of a sum or product as a sum or product of casts; it does
not prove the underlying inequality. In the triangle-inequality exercise,
first obtain the integer absolute-value bound, then scale it.

`omega` understands `natAbs`: from `0 ≤ a` it knows `(a.natAbs : Int) = a`,
and from `a < 0` it knows `(a.natAbs : Int) = -a`. When the sign of a
numerator is unknown, split on it with `by_cases h : 0 ≤ a`:

```lean
example (a d : Int) :
    (a.natAbs : Int) * d = a * d ∨ (a.natAbs : Int) * d = -(a * d) := by
  by_cases h : 0 ≤ a
  · have ha : (a.natAbs : Int) = a := by omega
    exact Or.inl (by rw [ha])
  · have ha : (a.natAbs : Int) = -a := by omega
    exact Or.inr (by rw [ha, Int.neg_mul])
```

Absolute value turns signed differences into distances. The triangle
inequality bounds a combined error by the sum of its parts; it will be the
main tool in the Cauchy unit. Density and the Archimedean property provide
small tolerances and sufficiently large bounds. Give the witnesses in words
before constructing them in Lean; a rational witness is built with
`MyRat.mk` from an integer numerator, an integer denominator, and a proof
that the denominator is positive.

## Toolkit

Order computation lemmas, in the `MyRat` namespace (`open MyRat` drops the
prefix):

- `lt_mk : mk a b hb < mk c d hd ↔ a * d < c * b`
- `le_mk : mk a b hb ≤ mk c d hd ↔ a * d ≤ c * b`
- `abs_mk : |mk a b hb| = mk (a.natAbs : Int) b hb`

From the `Rat` unit (`lake exe leanlings guide Rat/add_comm`):

- `add_mk`, `mul_mk`, `neg_mk`, `mk_eq`, `zero_def`, `ofInt_def`

Integer facts:

- `Int.mul_lt_mul_of_pos_right : a < b → 0 < c → a * c < b * c`
- `Int.mul_le_mul_of_nonneg_right : a ≤ b → 0 ≤ c → a * c ≤ b * c`
- `Int.mul_le_mul_of_nonneg_left : a ≤ b → 0 ≤ c → c * a ≤ c * b`
- `Int.mul_lt_mul_right : 0 < a → (b * a < c * a ↔ b < c)`
- `Int.mul_le_mul_right : 0 < a → (b * a ≤ c * a ↔ b ≤ c)`
- `Int.mul_pos : 0 < a → 0 < b → 0 < a * b`
- `Int.mul_nonneg : 0 ≤ a → 0 ≤ b → 0 ≤ a * b`
- `Int.mul_neg_of_neg_of_pos : a < 0 → 0 < b → a * b < 0`
- `Int.lt_trans : a < b → b < c → a < c`
- `Int.le_trans : a ≤ b → b ≤ c → a ≤ c`
- `Int.le_of_lt : a < b → a ≤ b`
- `Int.natAbs_mul : (a * b).natAbs = a.natAbs * b.natAbs`
- `Int.natAbs_neg : (-a).natAbs = a.natAbs`
- `Int.natAbs_add_le : (a + b).natAbs ≤ a.natAbs + b.natAbs`, stated in `Nat`
- `Int.neg_mul : -a * b = -(a * b)`
