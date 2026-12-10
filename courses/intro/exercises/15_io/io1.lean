/- # IO 1: Input and Output

  `IO` sequences side effects such as printing. `Unit` is the type with a
  single trivial value `()`, used when an action produces no useful data.
  A program's entry point `main` has type `IO Unit`:

    def main : IO Unit := do
      IO.println "Hello, World!"

  You can sequence IO actions with `do`:

    def main : IO Unit := do
      let name := "Lean"
      IO.println s!"Hello, {name}!"
      IO.println "Goodbye!"

  TODO: 1. Implement `greet` to print "Hello, {name}!"
           using `IO.println` and string interpolation `s!"..."`.
        2. Have `main` call `greet "Lean"` exactly once.

  Running this file should print exactly:

    Hello, Lean!
-/

-- Print "Hello, {name}!" using IO.println and s!"..."
def greet (name : String) : IO Unit := sorry

def main : IO Unit := do
  sorry
