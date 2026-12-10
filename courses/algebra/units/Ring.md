# Ring: two operations tied together

A **ring** combines a commutative additive group `(R, +, 0, -)` with a
multiplicative monoid `(R, *, 1)` linked by left and right distributivity.
Think of the integers (no multiplicative inverses except `1` and `-1`), or
`2x2` matrices (where multiplication is not even commutative).

The multiplicative axioms (`mul_assoc`, `one_mul`, `mul_one`) are inherited
unqualified from `Monoid`. All seven additive/distributive axioms live
qualified on `Ring`:

- `Ring.add_assoc : a + b + c = a + (b + c)`
- `Ring.zero_add : 0 + a = a`
- `Ring.add_zero : a + 0 = a`
- `Ring.neg_add_cancel : -a + a = 0`
- `Ring.add_comm : a + b = b + a`
- `Ring.left_distrib : a * (b + c) = a * b + a * c`
- `Ring.right_distrib : (a + b) * c = a * c + b * c`

Notice `Ring` gives only `-a + a = 0`; because addition is commutative,
`a + -a = 0` (`add_neg_cancel`) is proved first in `add_cancel` rather than
assumed. Subtraction is defined as `a - b = a + -b`, unfolded via unqualified
`sub_eq`.

```lean
import AlgebraLib.Prelude
open Algebra
example {R : Type} [Ring R] (a b : R) : a * (b + 0) = a * b := by
  rw [Ring.add_zero]
```

The first two exercises replay `Group` arguments in additive notation (`1` ->
`0`, `*` -> `+`, `⁻¹` -> `-`): `add_cancel` proves `add_neg_cancel`,
`add_left_cancel`, and `add_right_cancel`, and `neg_unique` proves `neg_zero`,
`neg_neg`, `neg_eq_of_add_eq_zero`, and `neg_add`. Having
`neg_eq_of_add_eq_zero` proved up front makes the sign rules right after
`zero_mul` concise.

The genuinely new algebra comes from distributivity: `0 * a = 0` and
`-a * b = -(a * b)` are *not* axioms. To get `0 * a = 0`, use distributivity to
show that adding `0 * a` to itself gives `0 * a` (`0 * a + 0 * a = 0 * a`),
then cancel additively. When specializing a law to zero, include the type
annotation, e.g. `Ring.neg_add_cancel (0 : R)`.

The 8 exercises (17 theorems) cover `add_cancel`, `neg_unique`, `zero_mul`,
`neg_mul`, `neg_mul_neg`, `mul_add_mul`, `sub_basics`, and `sub_distrib`.
