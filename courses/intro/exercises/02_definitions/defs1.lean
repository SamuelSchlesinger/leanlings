/- # Definitions 1: Exploring with #check and #eval

  Two commands for exploring Lean interactively:

  - `#eval expr`: evaluates an expression and prints the result
  - `#check expr`: shows the type of an expression

  Add `#eval 2 + 3` anywhere in this file and your editor (or
  `lake env lean path/to/file.lean`) prints `5`.
  Add `#check "hello"` to see `"hello" : String`.

  You can also write `value.method` (dot notation), like `"hello".length`.

  TODO: Use `#eval` to inspect each expression below, then replace each
        `sorry` with the resulting `Nat`.
-/

-- Evaluate `13 * 17` with `#eval`
def thirteenTimesSeventeen : Nat := sorry

-- Evaluate `"hello".length` with `#eval`
def helloLength : Nat := sorry

-- Evaluate `List.range 5` and `(List.range 5).length` with `#eval`
def rangeLength : Nat := sorry
