/- # Calc 2: Inequalities in Calc

  `calc` also works with `≤`, `<`, `≥`, `>` (type `>=` or `\ge` for `≥`)
  and mixtures of equality and inequality:

    calc a
        _ ≤ b := by ...
        _ < c := by ...   -- relations compose: a < c

  Each `_ ...` line must be on its own indented line. You may supply either
  a tactic block (`:= by exact h`) or a direct proof term (`:= h`).

  TODO: Complete these calculational proofs using `calc`.
-/

-- The `calc` skeleton is provided; justify each step.
theorem calc_trans (f : Nat → Nat)
    (h1 : f 0 ≤ f 1) (h2 : f 1 ≤ f 2) :
    f 0 ≤ f 2 := by
  calc f 0
      _ ≤ f 1 := by sorry
      _ ≤ f 2 := by sorry

-- Write a `calc` chain that mixes `=` and `≤`.
theorem calc_mixed (a b c : Nat) (h1 : a = b) (h2 : b ≤ c) :
    a ≤ c := by
  sorry

-- Write a three-step `calc` chain from `f 0` to `100`.
theorem calc_three (f : Nat → Nat)
    (h1 : f 0 ≤ f 1) (h2 : f 1 ≤ f 2) (h3 : f 2 ≤ 100) :
    f 0 ≤ 100 := by
  sorry
