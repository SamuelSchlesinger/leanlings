# Evidence can be an input

A proof of `P → Q` takes evidence of `P` and returns evidence of `Q`.
`intro hp` names the input when the goal is an implication. `exact` supplies
a proof of the current goal.

```lean
example (P Q : Prop) (step : P → Q) : P → Q := by
  intro hp
  exact step hp
```

You can also work backward: `apply step` changes a goal `Q` into `P`.
These are two views of the same proof.

To rewrite inside a hypothesis `h` instead of the goal, append `at h`:

```lean
import MyNatLib.Prelude
open MyNat
example (a b : ℕ) (h : a + 0 = b) : a = b := by
  rewrite [add_zero] at h
  exact h
```

To flip an equality or inequality in the goal, use the `symm` tactic. To flip
a proof `h : a = b` inline, use `h.symm : b = a` (and `Ne.symm` for `≠`).

Negation `¬ P` is `P → False`; inequality `x ≠ y` is notation for `x = y → False`.
A proof of `x ≠ y` therefore starts by assuming `x = y` (`intro h`) and
deriving a contradiction. The constructor facts about `0` and `succ` supply
the contradictions for the numeral exercises.

You can name an intermediate fact with `have hq : Q := step hp` and then use
`hq` later. This checks `step hp` as a proof of `Q`, like a local definition in
a program.
