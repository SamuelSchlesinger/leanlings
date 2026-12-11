/- # Definitions 2: Local Bindings (let)

  `let` introduces local definitions within an expression:

    let x := 5
    let y := x + 1
    y * 2          -- evaluates to 12

  Each `let` binding is followed by the expression that uses it.
  Keep successive `let` lines and the final expression aligned at the
  same column (Lean uses indentation to delimit blocks).

  TODO: Use let bindings to compute (a + b) * (a - b)
        where a = 10 and b = 3.
-/

def difference_of_squares : Nat :=
  sorry
