# Abstract Algebra

An algebraic structure is a type, some operations on it, and the laws those
operations satisfy. In this course every theorem is stated generically over a
type class from `AlgebraLib`: `{G : Type _} [Group G]` means your proof must
hold for *every* group `G`, using only the axioms declared in the class (and
earlier theorems in `Algebra`).

The prerequisites are the core tactics from `intro`: `rw`, `calc`, `intro`,
`exact`, `have`, `cases`, and `Classical.em` (used in `Field` to split on
whether `a = 0`).

Each exercise file lives inside `namespace Algebra` and imports the preceding
reference solution, so every earlier theorem is directly in scope. Symbols
follow ordinary algebra (`*`, `1`, `⁻¹`, `/`, `+`, `0`, `-`), but remember
that `*` names whatever binary operation the structure carries: Boolean
conjunction, composition of symmetries, or matrix multiplication.

## The tower of structures

| Unit | New axioms | Central idea |
| --- | --- | --- |
| `Magma` | binary `*` (no laws) | Warm up on a concrete operation (`Bool` with `&&`). |
| `Semigroup` | associativity | Re-parenthesize products without changing factor order. |
| `Monoid` | identity `1` | Uniqueness of identity by evaluating `e * 1`. |
| `Group` | two-sided inverses | Left/right cancellation and uniqueness of inverses. |
| `CommGroup` | commutative `*` | Reorder factors deliberately alongside associativity. |
| `Division` | derived `a / b = a * b⁻¹` | Unfold notation via `div_eq` and reuse group laws. |
| `Hom` | `GroupHom` preserving `*` | Deduce identity and inverse preservation from `map_mul`. |
| `Ring` | `+`, `0`, `-`, distributivity | Tie addition and multiplication together (zero and sign rules). |
| `CommRing` | commutative `*` on rings | Polynomial rearrangement (`sq_expand`). |
| `Field` | nonzero inverses, `0 ≠ 1` | Guarded cancellation and no zero divisors. |

These units are related, not nested inside a single multiplicative group. A
ring's multiplication is only a `Monoid`: nonzero elements need not have
inverses, and `a * b = 0` does not force `a = 0` or `b = 0`. A field adds
multiplicative inverses, but `0` still has no genuine inverse (`0⁻¹ = 0` by
convention), so inverse laws carry a nonzero hypothesis `a ≠ 0`.

## Axiom names at a glance

Unqualified names exported into `Algebra` (use them directly inside an
exercise):

- `mul_assoc : a * b * c = a * (b * c)`
- `one_mul : 1 * a = a`
- `mul_one : a * 1 = a`
- `div_eq : a / b = a * b⁻¹` (for `Group`)
- `sub_eq : a - b = a + -b` (for `Ring`)

Names shared across multiple classes stay qualified:

- `Group.inv_mul_cancel`, `Group.mul_inv_cancel`
- `CommGroup.mul_comm` (not exported; note `CommMonoid.mul_comm` is a separate class used for `Bool`)
- `Ring.add_assoc`, `Ring.zero_add`, `Ring.add_zero`, `Ring.neg_add_cancel`, `Ring.add_comm`, `Ring.left_distrib`, `Ring.right_distrib`
- `CommRing.mul_comm`
- `Field.mul_inv_cancel`, `Field.inv_zero`, `Field.zero_ne_one`

Note: `Field` also has exercises named `mul_inv_cancel` and `inv_mul_cancel`
that land unqualified in `Algebra` once imported; `Group`'s axioms remain
`Group.mul_inv_cancel` and `Group.inv_mul_cancel`. Earlier exercises you have
solved stay available unqualified inside `namespace Algebra`. Use `#check`
whenever you are unsure of a name or signature.

## Reading goals and planning rewrites

- `*` and `+` associate to the left: `a * b * c` means `(a * b) * c`.
- When a bare `rw [lemma]` matches the wrong subexpression, pass arguments
  explicitly, e.g. `rw [← mul_assoc b c d]` or `rw [CommGroup.mul_comm b c]`.
- When specializing a theorem to a numeral like `1` or `0`, give Lean the type
  explicitly if needed: `Group.inv_mul_cancel (1 : G)` or `Ring.neg_add_cancel (0 : R)`.
- Use `calc` when a rewrite sequence needs to introduce an inverse pair or zero
  sum from thin air: showing intermediate terms makes `mul_left_cancel` and
  `add_left_cancel` much easier to read and debug.
