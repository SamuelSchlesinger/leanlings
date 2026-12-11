# CommRing: commutative multiplication

A **commutative ring** adds one axiom to `Ring`:

- `CommRing.mul_comm : a * b = b * a`

All multiplicative monoid laws (`mul_assoc`, `one_mul`, `mul_one`), ring axioms
(`Ring.*`), and `Ring` theorems (including `mul_add_mul`) remain in scope.

```lean
import AlgebraLib.Prelude
open Algebra
example {R : Type} [CommRing R] (a b : R) : a * b + 0 = b * a := by
  rw [Ring.add_zero, CommRing.mul_comm]
```

This 1-exercise unit (`comm_ring`, 2 theorems) highlights two consequences that
fail in a non-commutative ring such as `2x2` matrices: rotating three factors
(`mul_rotate`: `a * b * c = b * c * a`), and expanding `(a + b) * (a + b)` with
matching middle terms `a * b`. Rather than distributing from scratch in
`sq_expand`, reuse `mul_add_mul` from `Ring` and swap the `b * a` term into
`a * b`. The goal writes `a * a + a * b + (a * b + b * b)` instead of
`2 * (a * b)` to avoid introducing numerals beyond `0` and `1`.
