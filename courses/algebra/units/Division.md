# Division: notation on top of a group

In `AlgebraLib`, group division is not a new axiom; it is shorthand for right
multiplication by the inverse:

- `div_eq : a / b = a * b⁻¹`

```lean
import AlgebraLib.Prelude
open Algebra
example {G : Type} [Group G] (a b : G) :
    (a / b) * 1 = a * b⁻¹ := by
  rw [div_eq, mul_one]
```

Every exercise in this unit starts the same way: rewrite with `div_eq` to turn
`a / b` into `a * b⁻¹`, then apply the group laws you already proved. In particular,
the two cancel exercises at the end fold directly into `mul_inv_cancel_right`
and `inv_mul_cancel_right` from the `Group` unit.

Remember `*` and `/` share left-associative precedence, so `a * b / b` parses
as `(a * b) / b` and `a / b * b` parses as `(a / b) * b`. Because every group
element is invertible, none of these lemmas carry a nonzero guard; contrast
that with multiplicative inverses in `Field`.
