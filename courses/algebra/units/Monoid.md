# Monoid: adding an identity

A **monoid** is a semigroup with a two-sided identity `1`, satisfying two
unqualified axioms:

- `one_mul : 1 * a = a`
- `mul_one : a * 1 = a`

The symbol `1` stands for the neutral element of the operation, not necessarily
the number one. For string concatenation it would be `""`; for integer addition
it would be `0`; for `Bool` under `&&` it is `true`.

```lean
import AlgebraLib.Prelude
open Algebra
example {M : Type} [Monoid M] (a : M) : 1 * (a * 1) = a := by
  rw [one_mul, mul_one]
```

The main result in this unit is **uniqueness** of the identity: even a *one-sided*
candidate `e` satisfying `∀ a, e * a = a` must equal `1`. Given such a
universal hypothesis `h`, you can instantiate it with any element of `M` that
connects `e` to `1`. Think of an expression you can simplify in two ways.

This unit has 2 exercises (4 theorems): `identity_laws` (`bool_one`,
`one_idempotent`) and `id_unique` (`id_unique_left`, `id_unique_right`).
