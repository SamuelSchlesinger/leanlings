/- # Functions 1: Defining Functions

  Functions are defined with `def`, listing parameters in parentheses
  before the return type:

    def functionName (param : ParamType) : ReturnType := body

  For example:
    def increment (n : Nat) : Nat := n + 1

  Functions can take multiple parameters, each in its own parenthesized group:

    def add (a : Nat) (b : Nat) : Nat := a + b

  Parameters of the same type can also be grouped together:

    def add (a b : Nat) : Nat := a + b

  On `Nat`, division rounds down: `5 / 2` is 2. Remember operator precedence:
  `/` binds tighter than `+`, so wrap a sum in parentheses before dividing.

  TODO: Replace each `sorry` below:
  - `square`: return the square of `n`.
  - `triple`: return three times `n`.
  - `average`: return the sum of `a` and `b` divided by 2, rounded down
    (for example, `average 2 3` should be 2).
-/

def square (n : Nat) : Nat := sorry

def triple (n : Nat) : Nat := sorry

def average (a b : Nat) : Nat := sorry
