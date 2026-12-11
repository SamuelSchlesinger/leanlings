# Hom: maps that preserve multiplication

A **group homomorphism** `f : GroupHom G H` bundles a function `f.toFun : G → H`
with a single law:

- `f.map_mul : ∀ a b : G, f.toFun (a * b) = f.toFun a * f.toFun b`

Because `GroupHom` does not declare a `CoeFun` coercion in this small library,
write `f.toFun a` (not `f a`). Familiar examples include `exp : (R, +) → (R>0, *)`,
the determinant `det` from invertible matrices to nonzero scalars, and the
sign of a permutation.

```lean
import AlgebraLib.Prelude
open Algebra
example {G H : Type} [Group G] [Group H] (f : GroupHom G H) (a b : G) :
    f.toFun (a * b) * 1 = f.toFun a * f.toFun b := by
  rw [mul_one, f.map_mul]
```

Keep track of which group each expression lives in: inside `f.toFun (...)`,
`*`, `1`, and `⁻¹` belong to `G`; outside, they belong to `H`.

Here is a complete homomorphism on any group, the identity map:

```lean
import AlgebraLib.Prelude
open Algebra
def identityHom {G : Type} [Group G] : GroupHom G G where
  toFun a := a
  map_mul _ _ := rfl

example {G : Type} [Group G] (a : G) : identityHom.toFun a = a := rfl
```

The notable twist of `GroupHom` is what it does *not* assume: there is no field
for `f.toFun 1 = 1` or `f.toFun a⁻¹ = (f.toFun a)⁻¹`. Both are forced by
`f.map_mul` alone once `H` has inverses and cancellation. (A monoid map does *not* automatically preserve the identity: on `Nat` under
multiplication, the constant map `x => 0` preserves products (`0 * 0 = 0`), yet
sends `1` to `0`, not `1`.)

This unit has 3 exercises (4 theorems): `map_one`, `map_inv`, and `map_div`
(`map_mul_inv`, `map_div`).
