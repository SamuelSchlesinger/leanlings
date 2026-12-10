# Separate points from distances

A metric space can have any type of points. Its distance function takes two
points and returns a nonnegative real, with symmetry, separation, and the
triangle inequality. The algebra in a distance estimate happens in the
real numbers even when the points are not numbers.

```lean
import Metric.Defs
open Analysis
example {X : Type} [MetricSpace X] (a b c : X) :
    dist a c ≤ dist b a + dist c b := by
  calc dist a c
      ≤ dist a b + dist b c := dist_triangle a b c
    _ = dist b a + dist c b := by rw [dist_comm a b, dist_comm b c]
```

Convergence bounds the distance to one fixed limit. A Cauchy condition
bounds distances between any two sufficiently late terms. A convergent
sequence is Cauchy because you can travel from one term to the other via
the limit and apply the triangle inequality.

    Converges x L := ∀ ε : MyRat, 0 < ε → ∃ N, ∀ n, N ≤ n → dist (x n) L < ofRat ε
    IsCauchySeq x := ∀ ε : MyRat, 0 < ε → ∃ N, ∀ m n, N ≤ m → N ≤ n → dist (x m) (x n) < ofRat ε
    IsComplete X  := ∀ x, IsCauchySeq x → ∃ L, Converges x L

The course definitions quantify over positive rational tolerances, embedded
in the real-valued distance. Follow the explicit `ofRat` conversions in
your goal when combining bounds: two bounds of `ofRat η` add up to
`ofRat η + ofRat η`, and `MyReal.ofRat_add` turns that back into a single
`ofRat`.

Note: the first file `Metric/tendsto_const.lean` proves `Converges.const`.

## Toolkit

- Axioms of `MetricSpace X`:
  - `dist_nonneg : ∀ x y, (0 : MyReal) ≤ dist x y`
  - `dist_self : ∀ x, dist x x = 0`
  - `dist_eq_zero : dist x y = 0 → x = y`
  - `dist_comm : ∀ x y, dist x y = dist y x`
  - `dist_triangle : ∀ x y z, dist x z ≤ dist x y + dist y z`
- Real order and arithmetic (`MyReal` namespace):
  - `MyReal.ofRat_pos : 0 < q → (0 : MyReal) < ofRat q`
  - `MyReal.ofRat_add : ofRat (a + b) = ofRat a + ofRat b`
  - `MyReal.add_lt_add : a < b → c < d → a + c < b + d`
  - `MyReal.lt_trans : x < y → y < z → x < z`
  - `MyReal.lt_of_le_of_lt : a ≤ b → b < c → a < c` (`Trans` instances let
    `calc` chain `≤`, `<`, and `=` steps automatically)
- From `Cauchy.Defs`:
  - `MyRat.exists_half : 0 < q → ∃ h, 0 < h ∧ h + h = q`
