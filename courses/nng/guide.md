# Building a theory one theorem at a time

This course introduces mathematical proof through natural numbers. Start with
the tutorial even if you already know the arithmetic: the point is to express
why each statement follows from the available facts.

The type `MyNat`, written `ℕ`, has constructors `0` and `succ`. Its arithmetic
operations are opaque and characterized by six stated axioms: the zero and
successor equations for addition, multiplication, and powers. Later theorems
are proved from those equations. This differs from evaluating arithmetic on
Lean's built-in `Nat`.

Imports supply the previous levels' reference theorems. You can therefore
work on one level at a time without a mistake in an earlier file breaking
the whole course. Names and theorem statements identify the task; replace
the `sorry` with your proof.

Read the assumptions above the goal before choosing a tactic. After each
tactic, inspect how the goal changes.

This port uses core Lean's `rw`, which tries `rfl` after rewriting and may
close a reflexive equality automatically. Reference solutions often use
`rewrite` followed by `rfl` to keep those two steps separate. Multi-step
rewrites can be chained in one list (`rw [h1, h2]`), and `repeat` applies a
tactic as many times as it matches.

The course uses standard Lean tactics rather than custom game wrappers:
`induction ... using MyNat.rec' with` for induction, `cases ... using
MyNat.casesOn' with` for zero/successor case splits, `rw [...] at h` to
rewrite a hypothesis, and ordinary function application (`step hp`) to use an
implication. Later worlds add `refine ⟨w, ?_⟩` and `obtain ⟨w, hw⟩ := h` for
`∃` / `≤`, and `rcases h with hleft | hright` for `∨`. The final world defines
one small macro, `simp_add`, showing how a proof pattern becomes automation.

Adapted from the Natural Number Game. See `NOTICE` and `LICENSE` in this
course for the original authors, license, and changes made in this port.

## A route through the worlds

| Worlds | Core focus |
| --- | --- |
| Tutorial | Rewriting subexpressions with `rw`, `←`, explicit inputs, and numeral lemmas |
| Addition | Proving identities by induction on the right argument |
| Multiplication, Power | Extending the equations for `*` and `^` using earlier worlds' theorems |
| Implication | Working with `→` and `≠` (`intro`, `apply`, `exact`, `rw ... at h`) |
| AdvAddition | Cancelling addition via `succ_inj`, and zero/successor `cases` |
| LessOrEqual | Witnesses (`refine`/`obtain`) and disjunctions (`left`/`right`, `rcases`) |
| AdvMultiplication | Tracking nonzero hypotheses and `generalizing` induction variables |
| Algorithm | Automating proofs with `simp only`, `simp_add`, and `decide` |

You do not need to finish the programming units of `intro` before starting this
course. If the distinction between a proposition and its proof is unfamiliar,
see `intro`'s `09_propositions` and `10_tactics` units alongside Implication world.

## When a tactic gets stuck

- **The rewrite found no match:** write down the left side of the lemma and
  look for that exact grouping in the goal. Try explicit arguments before
  adding more rewrite rules.
- **There are no goals left:** `rw` may already have closed a reflexive goal.
  Remove the next tactic, or use `rewrite` to inspect the intermediate equality.
- **The induction hypothesis does not apply:** compare its variables and
  hypotheses with the current goal. Later cancellation needs `generalizing`
  because a recursive step changes the other factor too.
- **Arithmetic automation does nothing:** `ℕ` here is `MyNat`, whose arithmetic
  is opaque, so use the six axioms and theorems you have proved.
