# Reading a proof task

In `(x : ℕ) (h : x = 3)`, `x` is a number and `h` is evidence of an
equality. After the final colon comes the proposition to prove. The tactics
after `by` construct its proof.

```lean
import MyNatLib.Prelude
open MyNat
example (x : ℕ) (h : x = 3) : succ x = succ 3 := by
  rewrite [h]
  rfl
```

The rewrite changes the goal to `succ 3 = succ 3`, which `rfl` closes.
To rewrite from right to left, place `←` before the lemma name (type `\l` then
space, or use ASCII `<-`).

The upcoming numeral lemmas name how small literals unfold to successors:
`one_eq_succ_zero` (`1 = succ 0`), `two_eq_succ_one` (`2 = succ 1`),
`three_eq_succ_two` (`3 = succ 2`), and `four_eq_succ_three` (`4 = succ 3`).
Together with the addition equations `add_zero` and `add_succ`, these give you
everything needed to simplify sums by hand.
