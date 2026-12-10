/- # IO 2: IO Actions

  IO actions can be combined in `do` blocks:

    def greetTwice (name : String) : IO Unit := do
      IO.println s!"Hello, {name}!"
      IO.println s!"Nice to meet you, {name}!"

  Common printing actions:
  - `IO.println`: print a value followed by a newline
  - `IO.print`: print without a newline

  To loop `n` times inside a `do` block, use `for i in List.range n do`.
  Remember `List.range n` produces `[0, 1, ..., n - 1]`.

  TODO: Implement `printCountdown` (start its body with `do`).
-/

-- Print numbers from n down to 1, each on its own line
-- Use a for loop with List.range
def printCountdown (n : Nat) : IO Unit := sorry

def main : IO Unit := do
  printCountdown 5
