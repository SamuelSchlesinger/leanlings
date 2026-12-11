/- # Functions 3: Higher-Order Functions

  Functions can take other functions as arguments.
  Lists have higher-order methods (dot notation `xs.map f` is shorthand
  for `List.map f xs`):

  - `xs.map f`:      apply `f` to every element
  - `xs.filter p`:   keep elements where `p` is true
  - `xs.foldl f init`: combine elements left-to-right starting from `init`

  Examples:
    [1, 2, 3].map (· + 10)       -- [11, 12, 13]
    [1, 2, 3, 4].filter (· > 2)  -- [3, 4]
    [2, 3, 4].foldl (· * ·) 1    -- 24   (1 * 2 * 3 * 4)

  `List Nat` is a list of natural numbers; `[]` is an empty list.
  A fold's function takes the accumulator first and the next element
  second. Starting at 1, the last example visits 2, then 6, then 24.

  For the even-number task, `%` gives the remainder after division:
  `7 % 3` is 1. An even number has remainder 0 when divided by 2.
  Use `==` to turn that comparison into the `Bool` a filter expects.
  Lean also converts decidable comparisons such as `n > 2` to `Bool`
  when a Boolean predicate is expected.

  TODO: Use `map`, `filter`, and `foldl` to transform the lists.
-/

-- Double every element of [1, 2, 3] to get [2, 4, 6]
def doubled : List Nat := [1, 2, 3].map sorry

-- Keep only the even numbers of [1, 2, 3, 4, 5, 6] to get [2, 4, 6]
def evens : List Nat := [1, 2, 3, 4, 5, 6].filter sorry

-- Sum all elements using foldl
def total : Nat := [10, 20, 30].foldl sorry sorry
