# Magma: one operation, no laws

A **magma** is a type equipped with a single binary operation `*` and no
axioms at all. Strings with concatenation form a magma; so do integers with
subtraction, which is neither associative nor commutative.

To start with something concrete, `AlgebraLib/Prelude.lean` equips `Bool` with
conjunction (`&&`) as `*` and `true` as `1`. Note that it actually registers a
full `CommMonoid Bool` instance so `Bool` works in `Monoid` later too, meaning
`mul_assoc` and `CommMonoid.mul_comm` already exist on `Bool`. Treat the
three theorems in `bool_magma` (`bool_and`, `bool_comm`, `bool_assoc`) as
finite checks by hand or via `decide` rather than calling the prebuilt instance.

```lean
import AlgebraLib.Prelude
open Algebra
example : (false * true : Bool) = false := by rfl
```

For concrete constants `rfl` works by computation. For universally quantified
equations over `Bool`, there are only finitely many truth-value combinations,
so `decide` can verify all of them (`4` pairs for `bool_comm`, `8` triples for
`bool_assoc`). In an arbitrary magma, finite search is gone: you can only prove
what follows from the axioms you assume.
