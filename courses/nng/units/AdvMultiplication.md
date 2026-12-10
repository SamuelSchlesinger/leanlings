# Track the nonzero assumption

Multiplication by zero loses information: `0 * b = 0 * c` tells you nothing
about `b` and `c`. Cancellation therefore requires a nonzero factor.

```lean
import LessOrEqual.le_two
open MyNat
example (a b : ℕ) (ha : a = 0) (hne : a ≠ 0) : b = 37 := by
  exact absurd ha hne
```

`absurd ha hne` closes any goal from contradictory proofs `ha : P` and
`hne : ¬ P` (since `hne ha : False`). Similarly, when your goal is `False`
and you have `h : a ≠ 0`, `apply h` reduces the goal to `a = 0`. A nonzero
natural is also a successor, so case analysis can turn `a ≠ 0` into constructor
information.

The hardest cancellation exercise needs a stronger induction hypothesis:
prove the statement for every possible value of the other factor.
`generalizing c` lets the successor branch apply that hypothesis to a new
value of `c`. The exercise explains why fixing `c` too early is insufficient.
