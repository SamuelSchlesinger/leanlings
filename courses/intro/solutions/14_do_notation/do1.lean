def safeDivide (a b : Nat) : Option Nat :=
  if b == 0 then none else some (a / b)

def divideThenDivide (a b c : Nat) : Option Nat := do
  let x ← safeDivide a b
  let y ← safeDivide x c
  return y

def safeSumDiv (a b c d : Nat) : Option Nat := do
  let x ← safeDivide a b
  let y ← safeDivide c d
  return x + y
