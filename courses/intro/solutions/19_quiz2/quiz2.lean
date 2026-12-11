def safeDivide (a b : Nat) : Option Nat :=
  if b == 0 then none else some (a / b)

def safeDivTwice (a b c : Nat) : Option Nat := do
  let x ← safeDivide a b
  safeDivide x c

def sumOfSquares (n : Nat) : Nat := Id.run do
  let mut total := 0
  for i in List.range n do
    let k := i + 1
    total := total + k * k
  return total

def countOccurrences [BEq α] (target : α) (l : List α) : Nat :=
  match l with
  | [] => 0
  | h :: t => (if h == target then 1 else 0) + countOccurrences target t

def requireMin (lo n : Nat) : Except String Nat :=
  if n >= lo then .ok n else .error "too small"

def requireMax (hi n : Nat) : Except String Nat :=
  if n <= hi then .ok n else .error "too large"

def checkBounds (lo hi n : Nat) : Except String Nat := do
  let x ← requireMin lo n
  requireMax hi x

def squaresAbove (limit : Nat) (a : Array Nat) : Array Nat :=
  (a.filter (· > limit)).map (fun x => x * x)

namespace PairUtils
  def mapFst {α β γ : Type} (f : α → γ) (p : α × β) : γ × β :=
    (f p.1, p.2)

  def swapPair {α β : Type} (p : α × β) : β × α :=
    (p.2, p.1)
end PairUtils

def swapAndBump (p : String × Nat) : Nat × String :=
  open PairUtils in
  mapFst (· + 1) (swapPair p)
