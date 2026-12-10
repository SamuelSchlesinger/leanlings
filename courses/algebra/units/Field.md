# Field: inverses with a guard

A **field** is a nontrivial commutative ring where every *nonzero* element has
a multiplicative inverse. Its three new axioms live qualified on `Field`:

- `Field.mul_inv_cancel : ∀ a : F, a ≠ 0 → a * a⁻¹ = 1`
- `Field.inv_zero : (0 : F)⁻¹ = 0` (totalization convention so `⁻¹` is defined everywhere)
- `Field.zero_ne_one : (0 : F) ≠ 1` (rules out the trivial one-element ring `{0}`)

```lean
import AlgebraLib.Prelude
open Algebra
example {F : Type} [Field F] (a : F) (ha : a ≠ 0) :
    a * a⁻¹ + 0 = 1 := by
  rw [Field.mul_inv_cancel a ha, Ring.add_zero]
```

Every time you invoke `Field.mul_inv_cancel` (or the theorems `mul_inv_cancel`
and `inv_mul_cancel` proved in `Field/mul_inv_cancel`), you must supply
evidence that the element is nonzero. When specializing to `1`, annotate the
type as `(1 : F)` and prove `(1 : F) ≠ 0` from `Field.zero_ne_one`.

In a general commutative ring, two nonzero elements can multiply to `0` (in
`Z/6Z`, `2 * 3 = 0` even though `2 ≠ 0` and `3 ≠ 0`). In a field, `a * b = 0`
forces `a = 0 ∨ b = 0` because any nonzero factor can be inverted. Since an
abstract field `F` has no decidable equality instance, splitting on `a = 0`
uses classical excluded middle (`Classical.em`):

```text
cases Classical.em (a = 0) with
| inl ha => ...   -- case a = 0
| inr ha => ...   -- case a ≠ 0
```

(`by_cases ha : a = 0` also works in core Lean 4.)

This unit has 6 exercises (8 theorems): `mul_inv_cancel` (`mul_inv_cancel`,
`inv_mul_cancel`), `field_inv_one`, `inv_ne_zero`, `mul_ne_zero`, `mul_eq_zero`
(`mul_eq_zero`, `mul_self_eq_zero`), and `field_mul_left_cancel`.
