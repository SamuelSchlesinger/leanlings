/- # Basics 3: String Operations

  Strings in Lean can be concatenated with `++`:
    "Hi, " ++ "world!"          -- evaluates to "Hi, world!"

  You can also use string interpolation with `s!"..."`:
    def lang : String := "Lean"
    def msg : String := s!"Welcome to {lang}!"   -- "Welcome to Lean!"

  Note: Lean can infer a definition's type when it is obvious, so
  `def name := "Lean"` has type `String` without an explicit `: String`.

  TODO: Make both `hello` and `greeting` equal "Hello, Lean!".
  Use `++` for `hello` and `s!"..."` interpolation for `greeting`.
  Include the comma, space, and exclamation mark in both results.
-/

-- Use `++` to concatenate two strings
def hello : String := sorry

-- Use `s!"..."` with `{name}` to interpolate a variable
def name := "Lean"
def greeting : String := sorry
