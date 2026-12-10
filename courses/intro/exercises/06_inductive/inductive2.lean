/- # Inductive Types 2: Data-Carrying Constructors

  Constructors can carry data:

    inductive Shape where
      | circle (radius : Float)
      | rectangle (width : Float) (height : Float)

  Pattern match to extract the data:

    match shape with
    | .circle r => ...
    | .rectangle w h => ...

  You can also pattern match directly with `fun`:

    fun | .circle r => ... | .rectangle _ _ => ...

  This is a shorthand for an anonymous function that
  immediately matches on its argument.

  The `.` prefix works when the expected type is known.

  TODO: Implement `getValueOr` using `match`,
        and `isOk` using `fun` pattern matching.
-/

inductive Result where
  | ok (value : Nat)
  | error (message : String)
  deriving Repr

-- Return the stored `Nat` if `.ok`, or `default` if `.error`.
def getValueOr (r : Result) (default : Nat) : Nat := sorry

-- Return `true` for `.ok` and `false` for `.error`, using `fun | ...`.
def isOk : Result → Bool := sorry
