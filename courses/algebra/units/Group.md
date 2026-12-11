# Group: reversible actions

A **group** is a monoid where every element has a two-sided inverse `a⁻¹`.
Because inverse laws recur later in `Field`, both axioms stay qualified:

- `Group.inv_mul_cancel : a⁻¹ * a = 1`
- `Group.mul_inv_cancel : a * a⁻¹ = 1`

The semigroup and monoid axioms (`mul_assoc`, `one_mul`, `mul_one`) stay
unqualified. Later, in `Ring`, addition *is* assumed commutative, so only one
inverse axiom (`Ring.neg_add_cancel`) is given and the other side is proved.
In a general `Group`, multiplication need not commute, so `AlgebraLib` supplies
both axioms directly.

```lean
import AlgebraLib.Prelude
open Algebra
example {G : Type} [Group G] (a : G) : (a * a⁻¹) * a = a := by
  rw [Group.mul_inv_cancel, one_mul]
```

Think of group elements as invertible actions: symmetries of a polygon,
bijections of a set, or invertible matrices under composition. Putting on socks
and then shoes is reversed by taking off the *shoes* first, then the *socks*,
which is why `(a * b)⁻¹ = b⁻¹ * a⁻¹` reverses order.

Two techniques carry this whole unit:

1. **Group and cancel**: use `mul_assoc` / `← mul_assoc` to move an element
   next to its inverse without changing order, cancel to `1`, then drop `1`.
2. **Cancel on a side with `calc`**: from `a * b = a * c`, insert `a⁻¹` on the
   left via `calc` (or reuse your left/right cancellation lemmas once proved!).

When instantiating a law at the identity constant, include the type annotation
so Lean knows which group `1` lives in, e.g. `Group.inv_mul_cancel (1 : G)`.
Unlike fields later, every element of a group has an inverse without any
nonzero check.

The 9 exercises (17 theorems) build up from `cancel_laws` through `inv_one`,
`mul_left_cancel`, `mul_right_cancel`, `inv_inv`, `inv_unique`, `eq_of_mul_inv`,
and `self_and_conj`, ending with the socks-and-shoes theorem `mul_inv_rev`.
