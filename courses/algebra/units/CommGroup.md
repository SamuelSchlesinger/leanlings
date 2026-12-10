# CommGroup: when order can change

A **commutative (abelian) group** adds one axiom to `Group`:

- `CommGroup.mul_comm : a * b = b * a`

(Note: `CommMonoid.mul_comm` is a separate class used for `Bool`, so inside a
`CommGroup` always qualify with `CommGroup.mul_comm`.)

```lean
import AlgebraLib.Prelude
open Algebra
example {G : Type} [CommGroup G] (a b c : G) :
    a * (b * c) = a * (c * b) := by
  rw [CommGroup.mul_comm b c]
```

Supplying explicit arguments to `CommGroup.mul_comm` picks out an inner
product; an unadorned `rw [CommGroup.mul_comm]` rewrites the outermost `*` it
finds first.

Reordering still works hand-in-hand with associativity: `mul_assoc` adjusts
grouping to make two factors adjacent, `CommGroup.mul_comm` swaps them, and
`mul_assoc` restores the parentheses. The helper lemmas `mul_left_comm` and
`mul_right_comm` package that 3-step dance for later rearrangements.

This unit has 2 exercises (5 theorems): `comm_basics` (`inv_comm`, `mul_inv`)
and `comm_rearrange` (`mul_left_comm`, `mul_right_comm`, `mul_mul_mul_comm`).
