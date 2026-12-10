# Multiplication uses addition

The new equations are `a * 0 = 0` and `a * succ b = a * b + a`.
The second describes one additional copy of `a`. As with addition, it
inspects the right argument.

```lean
import Addition.add_right_comm
open MyNat
example (a : ℕ) : a * 0 + a = a := by
  rewrite [mul_zero, zero_add]
  rfl
```

To prove a multiplication law by induction, use `mul_succ` to expose a
smaller product, apply the induction hypothesis, and solve the remaining
addition problem with the theorems from Addition world.

Note that `repeat` applies a tactic until it stops matching (for example,
`repeat rewrite [mul_comm c]`). Once you have commutativity and left
distributivity (`mul_add`), right distributivity (`add_mul`) follows without
another induction, and associativity (`mul_assoc`) wraps up the world.
