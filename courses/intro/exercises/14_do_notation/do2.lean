/- # Do Notation 2: Error Handling with Except

  `Except ε α` (error type `ε`, value type `α`) is like `Option`,
  but carries an error message on failure:
  - `Except.ok value`: success
  - `Except.error msg`: failure with a message

  `do` notation works the same way: `←` (or `<-`) extracts from `ok`
  and short-circuits on `error`. Note that `Except` has no built-in `BEq`
  instance, so `#eval validate 50` prints the result, while `==` will not
  work inside this file.

  TODO: Implement `validate` below using `checkPositive` and `checkSmall`.
-/

def checkPositive (n : Int) : Except String Int :=
  if n > 0 then .ok n else .error "must be positive"

def checkSmall (n : Int) : Except String Int :=
  if n < 100 then .ok n else .error "must be less than 100"

-- Validate that a number is both positive and small
-- Chain the two checks using do notation.
def validate (n : Int) : Except String Int := do
  sorry
