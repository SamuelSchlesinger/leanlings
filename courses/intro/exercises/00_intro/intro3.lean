/- # Intro 3: Reading Error Messages

  Practice reading a type mismatch one definition at a time.
  In each error, find the type of the value you supplied and the
  type Lean expected. Then use the task to decide what to change.

  A new type here is `Bool`: its two values are `true` and `false`.
  Neither value has quotes. The text "true" would be a `String`.

  TODO: Keep all three names, and make these definitions satisfy
  the requirements below:
  - `isReady` has type `Bool` and equals `true`.
  - `count` has type `Nat` and is greater than zero.
  - `message` has type `String` and equals "hello".

  Fix the first definition, check again, and then move to the next.
  Notice that some errors are fixed by changing the value and others by
  changing the type annotation.
-/

def isReady : Bool := "yes"

def count : Nat := true

def message : Nat := "hello"
