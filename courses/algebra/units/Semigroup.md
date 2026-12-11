# Semigroup: changing parentheses

A **semigroup** is a magma whose operation is associative:

```
mul_assoc : a * b * c = a * (b * c)
```

String concatenation, function composition, and matrix multiplication are all
associative without being commutative. Because `Semigroup` adds *only*
associativity, you can change how factors are grouped, never the order in
which they appear.

```lean
import AlgebraLib.Prelude
open Algebra
example {S : Type} [Semigroup S] (a b c : S) :
    (a * b) * c = a * (b * c) := by
  exact mul_assoc a b c
```

In Lean, `*` associates to the left, so `a * b * c * d` parses as
`((a * b) * c) * d`. Use `rw [mul_assoc]` to shift parentheses to the right
and `rw [← mul_assoc]` to shift them to the left. Remember that a rewrite can
take a compound product as a single argument (for example, `a * b` as the first
input to `mul_assoc`). If a bare `rw` picks the wrong subterm, pass explicit
arguments like `rw [mul_assoc (a * b) c d]`.

This unit has 2 exercises (6 theorems): `assoc_basics` (`assoc_symm`, `reassoc`,
`reassoc_back`) and `reassoc_deep` (`reassoc_pair`, `reassoc5`, `reassoc_mixed`).
