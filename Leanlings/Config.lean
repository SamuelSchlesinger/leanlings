import Leanlings.Exercise
import Leanlings.Course

namespace Leanlings.Config

private def introExercises : Array Exercise := #[
  -- 00_intro
  { name := "intro1", dir := "00_intro",
    hint := "A String is text between double quotes, like \"hello\".\nReplace only `sorry` with the greeting requested in the task, including its punctuation." },
  { name := "intro2", dir := "00_intro",
    hint := "Look at the type after the colon: it says `Nat` (natural number).\nWhat kind of value is \"seven\"? Change the value after `:=` to match the type." },
  { name := "intro3", dir := "00_intro",
    hint := "Read each error message carefully. It shows what Lean expected\nversus what you gave it. Fix each mismatch by changing the value or the type annotation." },

  -- 01_basics
  { name := "basics1", dir := "01_basics",
    hint := "Lean supports arithmetic operators: +, -, *, /, ^.\nWrite expressions that evaluate to the target values.\nTry `#eval 3 * 4` in your editor to test an expression." },
  { name := "basics2", dir := "01_basics",
    hint := "Use `++` to concatenate strings, e.g. \"Hi, \" ++ \"world!\".\nUse `s!\"...{variable}...\"` for string interpolation." },
  { name := "basics3", dir := "01_basics",
    hint := "Boolean operators combine Bool values.\nWhat does AND (&&) do? What does OR (||) do? What does NOT (!) do?\nThink through the truth table for each operator." },

  -- 02_definitions
  { name := "defs1", dir := "02_definitions",
    hint := "Use `#eval` in your editor (or `lake env lean <file>`) to compute each value.\nFor example, try `#eval 13 * 17` to see what it prints." },
  { name := "defs2", dir := "02_definitions",
    hint := "The `let` keyword creates a local name for a value.\nKeep successive `let` lines and the final return expression aligned in the same column." },

  -- 03_functions
  { name := "functions1", dir := "03_functions",
    hint := "Use each parameter in its function body (`n * n`, `n * 3`, sum over 2).\nRemember `/` binds tighter than `+`, so wrap the sum in parentheses before dividing." },
  { name := "functions2", dir := "03_functions",
    hint := "For `doubler` and `isZero`, `fun n =>` is already written: fill in only the body.\nFor `tripler`, replace `sorry` with a whole function using `·` (e.g. `(· + 1)`)." },
  { name := "functions3", dir := "03_functions",
    hint := "For the filter, `n % 2` is the remainder after dividing `n` by 2.\nUse `==` to compare it with zero. A fold receives its accumulator first, then the next element." },

  -- 04_control_flow
  { name := "if1", dir := "04_control_flow",
    hint := "`if/then/else` in Lean: `if condition then value1 else value2`.\nBoth branches must return the same type.\nWhen testing negative numbers with `#eval`, wrap them in parentheses: `abs (-3)`." },
  { name := "if2", dir := "04_control_flow",
    hint := "Chain `if / else if / else` to handle the three mutually exclusive cases (`>`, `==`, and `<`)." },
  { name := "match1", dir := "04_control_flow",
    hint := "`Option` has two constructors: `some val` and `none`.\nMatch on both cases and return the value or the default." },

  -- 05_structures
  { name := "structs1", dir := "05_structures",
    hint := "Create a struct with `{ fieldName := value, ... }` syntax.\nWhat fields does `Person` have?" },
  { name := "structs2", dir := "05_structures",
    hint := "Access fields with dot notation: `p.firstName`, `p.age`.\nFor `birthday`, use update syntax: `{ p with age := ... }`." },
  { name := "structs3", dir := "05_structures",
    hint := "When a field has a default value, you can omit it.\nUse `{}` for all defaults, or `{ field := val }` to override selected fields." },

  -- 06_inductive
  { name := "inductive1", dir := "06_inductive",
    hint := "Pattern match on `d` with `match d with`.\nBecause `open Direction in` is above `def opposite`, you can write either `north` or `.north`." },
  { name := "inductive2", dir := "06_inductive",
    hint := "Pattern match to extract data from constructors (`match r with` or `fun | ...`).\nUse `_` to ignore values you do not need." },
  { name := "inductive3", dir := "06_inductive",
    hint := "For `isNum`, drop `:=` if writing `| .num _ => ...` directly under `def`.\nFor `sampleExpr`, build the expression tree using `.num`, `.add`, and `.mul`." },

  -- 07_recursion
  { name := "recursion1", dir := "07_recursion",
    hint := "Drop `:=` and match `0` and `n + 1`.\nThe base case is 1 (empty product); the step multiplies `n + 1` by `factorial n`." },
  { name := "recursion2", dir := "07_recursion",
    hint := "Recursion on `List` has two cases (drop `:=` for `| ... =>` clauses):\n- empty list `[]`: what is the base sum?\n- `h :: t`: combine the head with the recursive result on `t`." },
  { name := "recursion3", dir := "07_recursion",
    hint := "Carry an accumulator list via a `where` helper, starting from `[]`.\nAt each step, peel off the head `h` and place it at the front of `acc`.",
    moreHint := "Call `go l []` inside `reverse`, then define:\n  where\n    go : List α → List α → List α\n      | [], acc     => acc\n      | h :: t, acc => go t (h :: acc)\nNotice `[1, 2, 3]` steps through `([], [1], [2, 1], [3, 2, 1])`." },
  { name := "recursion4", dir := "07_recursion",
    hint := "Match each `Expr` constructor: `.num n`, `.add a b`, and `.mul a b`.\nCall the function recursively on both sub-expressions.",
    moreHint := "Remove `:=` before `sorry` so you can write equation clauses:\n- In `eval`: `.num n => n`, `.add a b => eval a + eval b`, `.mul a b => eval a * eval b`.\n- In `countNums`: `.num _ => 1`, and add the counts of `a` and `b` for both `.add` and `.mul`." },

  -- 08_proving_code
  { name := "proving1", dir := "08_proving_code",
    hint := "`rfl` proves that two expressions are equal when they\nreduce by definition to the same value." },
  { name := "proving2", dir := "08_proving_code",
    hint := "Use `rfl` when both sides match by definition (`triple_0` and `triple_def`).\nFor `zero_add` and `double_add`, unfold any local definition before `omega`." },
  { name := "proving3", dir := "08_proving_code",
    hint := "First unfold `double` with `unfold double` or `simp [double]`.\nThen run `omega` to solve the resulting linear arithmetic goal." },

  -- 09_propositions
  { name := "props1", dir := "09_propositions",
    hint := "`True.intro` proves `True`, and `rfl` proves `a = a`.\nWhen assuming `h : False`, `nomatch h` (or `h.elim`) proves any goal." },
  { name := "props2", dir := "09_propositions",
    hint := "For `A ∧ B`, provide both proofs with `⟨proof_a, proof_b⟩`.\nFor `A ∨ B`, choose one side with `Or.inl` or `Or.inr`." },
  { name := "props3", dir := "09_propositions",
    hint := "A proof of `P → Q` is a function: `fun (h : P) => ...proof of Q...`.\nNegation `¬P` means `P → False`.\n`absurd hp hnp` derives anything from `hp : P` and `hnp : ¬P`." },

  -- 10_tactics
  { name := "tactics1", dir := "10_tactics",
    hint := "`intro` moves one or more hypotheses from the goal into your context.\n`exact` closes the goal with a term of the right type.\nStart with `intro`, end with `exact`." },
  { name := "tactics2", dir := "10_tactics",
    hint := "`apply f` works backwards from the goal.\n`constructor` splits `A ∧ B` into two subgoals.\nUse `h.left` and `h.right` (or `h.1`, `h.2`) for conjunction parts." },
  { name := "tactics3", dir := "10_tactics",
    hint := "`rw [h]` replaces the left side of `h` with the right side in the goal.\n`rw [← h]` (or `rw [<- h]`) rewrites the other direction.\n`rw` closes the goal automatically if both sides become identical." },
  { name := "tactics4", dir := "10_tactics",
    hint := "Pick the tactic that matches each goal: `omega` for linear arithmetic,\n`simp` for standard library list laws, and `decide` for concrete decidable facts." },

  -- 11_induction
  { name := "induction1", dir := "11_induction",
    hint := "`myAdd_zero` holds by definition (`rfl`).\nFor `myAdd_zero_left`, induct on `n` and unfold `myAdd` in the step case.",
    moreHint := "Structure `myAdd_zero_left` as:\n  induction n with\n  | zero => rfl\n  | succ k ih =>\n    unfold myAdd\n    rw [ih]\n(`simp [myAdd, ih]` also handles the `succ` branch in one line.)" },
  { name := "induction2", dir := "11_induction",
    hint := "Induct on `l1` with `nil` and `cons h t ih`.\nUnfold `myLength` in each branch and apply the induction hypothesis `ih`.",
    moreHint := "Both branches simplify neatly with `simp`:\n- `nil => simp [myLength]`\n- `cons h t ih => simp [myLength, ih, Nat.add_assoc]`\nIf doing it by hand with `rw`, rearrange `1 + (myLength t + myLength l2)` with `Nat.add_assoc` (or `omega`)." },

  -- 12_typeclasses
  { name := "typeclasses1", dir := "12_typeclasses",
    hint := "Implement `toString` by pattern matching on each `Color` constructor.\nDrop `:=` if writing `| .red => ...` clauses directly under `toString`." },
  { name := "typeclasses2", dir := "12_typeclasses",
    hint := "Match pairs of `Suit` constructors for `BEq`, and match each single constructor for `Describable`.\nCall `Describable.describe` (or `open Describable in`) when testing with `#eval`.",
    moreHint := "Inside `instance : BEq Suit where`, write `beq` without `:=` and list the four diagonal cases:\n  | .hearts, .hearts => true\n  ...\n  | _, _ => false\nInside `instance : Describable Suit where`, map each constructor to its capitalized name (\"Hearts\", \"Diamonds\", \"Clubs\", \"Spades\")." },

  -- 13_quiz
  { name := "quiz1", dir := "13_quiz",
    hint := "Work through the numbered parts in order. Keep your functions passing `#eval` checks before proving properties about them.",
    moreHint := "Key patterns for the harder items:\n- Drop `:=` before writing `| pattern => ...` clauses directly under `def`.\n- `Book.withRating`: update with `{ b with rating := r }`.\n- `science_ne_history`: `≠` is `= → False`, so `intro h; nomatch h`.\n- `genre_cases`: drop `by` and write `match g with` returning `Or.inl rfl`, `Or.inr (Or.inl rfl)`, `Or.inr (Or.inr rfl)` (or keep `by` and add `exact` inside each branch).\n- `pageCount_append` / `bookTitles_append`: `induction l1 with` and `simp [pageCount, ih, Nat.add_assoc]` / `simp [bookTitles, ih]`." },

  -- 14_do_notation
  { name := "do1", dir := "14_do_notation",
    hint := "Use `←` (or `<-`) inside `do` to unwrap `Option` values returned by `safeDivide`.\nIf either step yields `none`, the whole `do` block returns `none`.",
    moreHint := "Pattern for both functions:\n- `divideThenDivide a b c`: bind `let x ← safeDivide a b`, then run `safeDivide x c` (or bind `let y ← safeDivide x c` and `return y`).\n- `safeSumDiv a b c d`: bind `let x ← safeDivide a b` and `let y ← safeDivide c d`, then `return x + y`." },
  { name := "do2", dir := "14_do_notation",
    hint := "Chain `checkPositive` and `checkSmall` inside the `do` block with `←`.\n`Except` short-circuits on `.error message`.",
    moreHint := "Run `checkPositive` first so non-positive inputs fail with \"must be positive\":\n  let x ← checkPositive n\n  checkSmall x\nTest with `#eval validate 50` (not `==`, since `Except` lacks a default `BEq` instance)." },
  { name := "do3", dir := "14_do_notation",
    hint := "Use `let mut` for a mutable variable and `for x in l do` to iterate.\nInside `do`, a one-armed `if cond then stmt` needs no `else`.",
    moreHint := "Inside `Id.run do`:\n- `countWhere`: start `let mut count := 0`, loop `for x in l do`, increment with `count := count + 1` when `p x` holds, then `return count`.\n- `listMax`: start `let mut mx := 0`, update `if x > mx then mx := x`, then `return mx`." },

  -- 15_io
  { name := "io1", dir := "15_io",
    hint := "In `greet`, call `IO.println` with `s!\"...{name}...\"`.\nIn `main`, call `greet \"Lean\"` once.",
    expectedOutput := some "Hello, Lean!\n" },
  { name := "io2", dir := "15_io",
    hint := "Start `printCountdown` with `do`. `List.range n` gives `[0, 1, ..., n - 1]`,\nso subtract `i` from `n` inside the loop to count down from `n` to `1`.",
    expectedOutput := some "5\n4\n3\n2\n1\n" },

  -- 16_implicit
  { name := "implicit1", dir := "16_implicit",
    hint := "`p.1` is the first element of a pair, `p.2` is the second.\nBuild a new pair with `(a, b)`." },
  { name := "implicit2", dir := "16_implicit",
    hint := "Recurse on `l` using `match l with | [] => ... | h :: t => ...`.\nFor `myDedup`, keep each value's last occurrence by testing whether `h` still appears in `t`.",
    moreHint := "- `myContains`: return `false` on `[]`, and `h == x || myContains x t` on `h :: t`.\n- `myDedup`: return `[]` on `[]`, and on `h :: t` branch with `if myContains h t then myDedup t else h :: myDedup t`." },

  -- 17_arrays
  { name := "arrays1", dir := "17_arrays",
    hint := "`.map` transforms each element. `.foldl` combines elements\nleft-to-right with an accumulator. `.filter` keeps elements matching a predicate." },
  { name := "arrays2", dir := "17_arrays",
    hint := "Use `Id.run do` with a `let mut` array, a `for` loop, and `.push`.\nFor `myReverse`, walk `i` across `List.range a.size` and index from the back.",
    moreHint := "- `squares`: loop `for i in List.range 10 do` and do `a := a.push (i * i)`.\n- `myReverse`: start `let mut result := #[]`, loop `for i in List.range a.size do`, and push `a[a.size - 1 - i]!` (note `i < a.size`, so the index stays in bounds)." },

  -- 18_namespaces
  { name := "ns1", dir := "18_namespaces",
    hint := "Define `square` and `cube` inside `namespace MyMath`.\nUse `open MyMath in` before the body of `sumOfPowers` to call them without prefix." },
  { name := "ns2", dir := "18_namespaces",
    hint := "Drop `:=` before `sorry` to match `[]` and `h :: t` directly.\nCompare each head element against `x` with `==` and recurse on `t`.",
    moreHint := "Because `variable {α : Type} [BEq α]` is in scope, `==` works directly:\n- `myElem`: `| [] => false` and `| h :: t => h == x || myElem x t`.\n- `myRemoveAll`: `| [] => []` and `| h :: t => if h == x then myRemoveAll x t else h :: myRemoveAll x t`." },

  -- 19_quiz2
  { name := "quiz2", dir := "19_quiz2",
    hint := "Work one part at a time covering Units 14 and 16-18: `Option` `do`, `Id.run do` loop,\n`[BEq α]` recursion, `Except` `do`, `Array` filter/map, and `PairUtils` namespace.",
    moreHint := "Per-part sketch:\n1. `safeDivTwice`: bind `let x ← safeDivide a b`, then `safeDivide x c`.\n2. `sumOfSquares`: `List.range n` goes `0 .. n - 1`, so accumulate `(i + 1) * (i + 1)`.\n3. `countOccurrences`: match `[]` -> `0`, `h :: t` -> `(if h == target then 1 else 0) + countOccurrences target t`.\n4. `checkBounds`: bind `let x ← requireMin lo n`, then `requireMax hi x`.\n5. `squaresAbove`: `(a.filter (· > limit)).map (fun x => x * x)` (or loop with `push`).\n6. `PairUtils`: `mapFst` returns `(f p.1, p.2)`, `swapPair` returns `(p.2, p.1)`, and `swapAndBump` uses `open PairUtils in mapFst (· + 1) (swapPair p)`." },

  -- 20_exists
  { name := "exists1", dir := "20_exists",
    hint := "In tactic mode, supply a witness and proof with `exact ⟨witness, proof⟩` (or `refine ⟨witness, ?_⟩`).\nFor `exists_greater`, what number is always strictly greater than `n`?" },
  { name := "exists2", dir := "20_exists",
    hint := "Unpack `h` with `let ⟨n, hn⟩ := h` to access the witness `n` and proof `hn`.\nThen build the new existential with `exact ⟨witness, proof⟩`.",
    moreHint := "- `exists_left`: after `let ⟨n, hn⟩ := h`, supply `exact ⟨n, hn.left⟩`.\n- `exists_shift`: after `let ⟨n, hn⟩ := h`, the witness is `n + 1`, and the proof pair is `⟨by omega, hn⟩`." },

  -- 21_cases_have
  { name := "cases1", dir := "21_cases_have",
    hint := "For `And`, `cases` gives you both components (`| intro left right =>`).\nFor `Or`, `cases` splits into two branches (`| inl ... =>` and `| inr ... =>`)." },
  { name := "have1", dir := "21_cases_have",
    hint := "`have` introduces an intermediate fact: `have name : Type := proof`.\nBuild the final goal step by step." },
  { name := "cases2", dir := "21_cases_have",
    hint := "`cases` on a `Nat` gives `zero` and `succ`.\n`cases` on a `Bool` gives `true` and `false`.\nUse `<;>` to run a tactic on all subgoals at once." },

  -- 22_calc
  { name := "calc1", dir := "22_calc",
    hint := "Build an equality chain with `calc`, starting from the left side of the goal.\nKeep every `_ = ... := by ...` step indented on its own line.",
    moreHint := "For `calc_chain`, write:\n  calc f 5\n      _ = g 5 + 1   := by rw [h1]\n      _ = 5 * 2 + 1 := by rw [h2]\n      _ = 11        := by rfl" },
  { name := "calc2", dir := "22_calc",
    hint := "Mix `_ = ...` and `_ ≤ ...` steps inside `calc`.\nEach step is justified either by `by ...` or by a direct proof term.",
    moreHint := "Example for `calc_mixed`:\n  calc a\n      _ = b := by rw [h1]\n      _ ≤ c := by exact h2\nLean combines `=` and `≤` automatically across consecutive lines." },

  -- 23_classical
  { name := "classical1", dir := "23_classical",
    hint := "`Classical.em P` gives `P ∨ ¬P` for any proposition `P`.\n`apply Classical.byContradiction` turns goal `P` into `¬P → False`.",
    moreHint := "- `em_example`: `Classical.em P` directly closes the goal.\n- `dne`: `apply Classical.byContradiction; exact h` (remember `¬¬P` is `¬P → False`).\n- `by_contradiction_example`: `apply Classical.byContradiction`, then `intro hnp`, and apply `hnq` to `h hnp`." },
  { name := "classical2", dir := "23_classical",
    hint := "Prove `contrapositive` constructively by introducing `¬Q` and `P`.\nFor the classical two, split with `cases Classical.em ... with`.",
    moreHint := "- `contrapositive_reverse`: `intro hp`, then `cases Classical.em Q with | inl hq => exact hq | inr hnq => exact absurd hp (h hnq)`.\n- `not_or_of_imp`: `cases Classical.em P with | inl hp => exact Or.inr (h hp) | inr hnp => exact Or.inl hnp`." },

  -- 24_nat_proofs
  { name := "nat1", dir := "24_nat_proofs",
    hint := "`omega` closes all six linear `Nat` goals directly.\nFor extra practice, apply the named `Nat.*` lemmas listed in the header.",
    moreHint := "Direct library terms:\n- `Nat.add_comm a b`, `Nat.add_assoc a b c`, `⟨Nat.zero_add n, Nat.add_zero n⟩`\n- `Nat.le_trans h1 h2`, `Nat.add_le_add_right h c`, `Nat.le_antisymm h1 h2`" },
  { name := "nat2", dir := "24_nat_proofs",
    hint := "For `sumTo_formula`, use `induction n with` and a `calc` chain in the `succ` branch.\n`sumTo_mono` unfolds without induction using `simp [sumTo]`.",
    moreHint := "In `sumTo_formula`'s `succ k ih` branch:\n  calc 2 * sumTo (k + 1)\n      _ = 2 * (sumTo k + (k + 1)) := rfl\n      _ = 2 * sumTo k + 2 * (k + 1) := Nat.mul_add 2 (sumTo k) (k + 1)\n      _ = k * (k + 1) + 2 * (k + 1) := by rw [ih]\n      _ = (k + 2) * (k + 1) := (Nat.add_mul k 2 (k + 1)).symm\n      _ = (k + 1) * (k + 2) := Nat.mul_comm (k + 2) (k + 1)" },

  -- 25_list_proofs
  { name := "list1", dir := "25_list_proofs",
    hint := "`simp` knows all five standard `List` lemmas listed in the header.\nFor extra practice, prove the append and `map` laws by `induction`.",
    moreHint := "For manual induction on `a` (or `l`), pair the `nil` case (`simp` for `length_append'`, `rfl` for the others) with:\n- `append_assoc'`: `rw [List.cons_append, List.cons_append, List.cons_append, ih]`\n- `length_append'`: `rw [List.cons_append, List.length_cons, List.length_cons, ih]; omega`\n- `map_length`: `rw [List.map_cons, List.length_cons, List.length_cons, ih]`\n- `map_id'`: `rw [List.map_cons, id_eq, ih]`" },
  { name := "list2", dir := "25_list_proofs",
    hint := "Induct on the first list argument in each theorem.\nIn each branch, unfold `myAppend` with `simp [myAppend]`.",
    moreHint := "Every one of the three theorems follows the same skeleton (use `l` for `myAppend_nil`, `a` for the other two):\n  induction a with\n  | nil => simp [myAppend]\n  | cons h t ih => simp [myAppend, ih]" },

  -- 26_final_quiz
  { name := "quiz3", dir := "26_final_quiz",
    hint := "Drop `:=` under each `def` to match `.leaf` and `.node l v r`.\nInductive proofs use `induction t with | leaf => ... | node l v r ihl ihr => ...`.",
    moreHint := "Tips for the trickier proofs:\n- `Tree.depth`: `.leaf => 0` and `.node l _ r => 1 + max l.depth r.depth`.\n- `Tree.size_mirror`: `simp [mirror, size, ihl, ihr]; omega`.\n- `Tree.toList_length`: `simp [toList, size, ihl, ihr]; omega`.\n- `Tree.depth_mirror`: `simp [mirror, depth, ihl, ihr, Nat.max_comm]`.\n- `Tree.depth_le_size`: unfold with `simp [depth, size]` then `omega` using `ihl` and `ihr`.\n- `Tree.node_has_element`: supply witness `v` with `exact ⟨v, by simp [toList]⟩`.\n- `Tree.size_zero_iff_leaf`: `constructor`; forward direction `intro h; cases t with | leaf => rfl | node _ _ _ => simp [size] at h`." }
]

private def introWelcome : String :=
  "Welcome to Leanlings!\n\n" ++
  "Leanlings teaches Lean 4 through small, hands-on exercises.\n\n" ++
  "Here's how it works:\n" ++
  "1. Each exercise is a Lean file with something to fix\n" ++
  "2. Open the file in your editor and read its header comment\n" ++
  "3. Run `lake exe leanlings run` to check your solution\n" ++
  "4. Run `lake exe leanlings next` to advance\n\n" ++
  "Useful commands:\n" ++
  "  lake exe leanlings watch       -- auto-check on save\n" ++
  "  lake exe leanlings hint        -- get a hint for the current exercise\n" ++
  "  lake exe leanlings hint --more -- show extra detail when available\n" ++
  "  lake exe leanlings guide       -- open the course guide\n"

private def introFinal : String :=
  "Congratulations! You've completed the Introduction to Lean 4 course!\n\n" ++
  "You have practiced the foundations of Lean 4, including:\n" ++
  "  - Basic types, definitions, and functions\n" ++
  "  - Control flow and pattern matching\n" ++
  "  - Structures and inductive types\n" ++
  "  - Recursion\n" ++
  "  - Proving properties of your code\n" ++
  "  - Propositions and proofs\n" ++
  "  - Tactic-based proving and induction\n" ++
  "  - Type classes\n" ++
  "  - Do notation and IO\n" ++
  "  - Implicit arguments, arrays, and namespaces\n" ++
  "  - Existential, calculational, and classical proofs\n" ++
  "  - Proving properties of Nat, List, and binary trees\n\n" ++
  "Keep exploring! Check out:\n" ++
  "  - Theorem Proving in Lean 4: https://lean-lang.org/theorem_proving_in_lean4/\n" ++
  "  - Functional Programming in Lean: https://lean-lang.org/functional_programming_in_lean/\n" ++
  "  - Mathematics in Lean: https://leanprover-community.github.io/mathematics_in_lean/\n" ++
  "  - Mathlib (Lean's math library): https://leanprover-community.github.io/mathlib4_docs/\n"

/-- The introductory course: programming and proof fundamentals in Lean 4. -/
def intro : Course :=
  mkCourse "intro" "Introduction to Lean 4"
    "Programming and theorem proving fundamentals: 65 exercises across 27 units."
    introExercises (welcome := introWelcome) (final := introFinal)

private def nngExercises : Array Exercise := #[
  -- Tutorial
  { name := "rfl", dir := "Tutorial",
    hint := "The whole proof is `rfl`. It closes any goal of the form `X = X`." },
  { name := "rw", dir := "Tutorial",
    hint := "Run `rw [h]` to replace `y` with `x + 7` (it also tries `rfl` and closes the goal). Use `rewrite [h]` followed by `rfl` to see the intermediate goal." },
  { name := "two_eq_ss0", dir := "Tutorial",
    hint := "Start with `rw [two_eq_succ_one]` to begin to break `2` down into its definition." },
  { name := "rw_backwards", dir := "Tutorial",
    hint := "Try `rw [← one_eq_succ_zero]` to change `succ 0` into `1`." },
  { name := "add_zero", dir := "Tutorial",
    hint := "`rw [add_zero]` will change `b + 0` into `b`." },
  { name := "add_zero2", dir := "Tutorial",
    hint := "Try `rw [add_zero c]`." },
  { name := "succ_eq_add_one", dir := "Tutorial",
    hint := "Start by unravelling the `1` with `one_eq_succ_zero`." },
  { name := "twoaddtwo", dir := "Tutorial",
    hint := "Unfold only the second `2` first so the addition rule for `succ` applies, then unfold `4` on the right to match.",
    moreHint := "Target the second `2` with `rewrite (config := { occs := .pos [2] }) [two_eq_succ_one]`. Then step through `add_succ`, `one_eq_succ_zero`, `add_succ`, and `add_zero`. Unfold the right side with `four_eq_succ_three` and `three_eq_succ_two`, and close with `rfl`." },
  -- Addition
  { name := "zero_add", dir := "Addition",
    hint := "Induct on `n` so you can apply the `add_zero` and `add_succ` axioms directly.",
    moreHint := "Use `induction n using MyNat.rec' with` and branches `| zero =>` and `| succ d hd =>`. In the base case, `rewrite [add_zero]; rfl`. In the step, `rewrite [add_succ, hd]; rfl`." },
  { name := "succ_add", dir := "Addition",
    hint := "Induct on `b` (the right input of `+`), so `add_zero` and `add_succ` match on both sides." },
  { name := "add_comm", dir := "Addition",
    hint := "Induct on either `a` or `b`, matching each branch with the corresponding `zero_add` or `succ_add` lemma.",
    moreHint := "With `induction b using MyNat.rec' with`, close `zero` with `rewrite [add_zero, zero_add]; rfl` and `succ d hd` with `rewrite [add_succ, succ_add, hd]; rfl`." },
  { name := "add_assoc", dir := "Addition",
    hint := "Remember that `a + b + c` means `(a + b) + c`. Induct on the rightmost variable `c`.",
    moreHint := "In `induction c using MyNat.rec' with`, the `zero` case closes with `rewrite [add_zero, add_zero]; rfl`. In `succ d hd`, use `rewrite [add_succ, add_succ, hd, add_succ]; rfl`." },
  { name := "add_right_comm", dir := "Addition",
    hint := "Reassociate to expose `b + c`, commute those two terms, then put the parentheses back.",
    moreHint := "No induction needed: `rewrite [add_assoc]`, swap the inner sum with explicit arguments `rewrite [add_comm b c]`, reassociate back with `rewrite [← add_assoc]`, and finish with `rfl`." },
  -- Multiplication
  { name := "mul_one", dir := "Multiplication",
    hint := "Rewrite `1` as `succ 0`; `mul_succ` exposes multiplication by zero and one final addition." },
  { name := "zero_mul", dir := "Multiplication",
    hint := "Induct on `m`. In the successor case, `mul_succ` exposes the smaller product from the induction hypothesis." },
  { name := "succ_mul", dir := "Multiplication",
    hint := "Induct on `b` so `mul_succ` simplifies both sides, then rearrange the resulting sums.",
    moreHint := "In `zero`, rewrite with `mul_zero` twice and `add_zero`. In `succ d hd`, run `rewrite [mul_succ, mul_succ, hd]`, pull the two successors out with `add_succ` twice, and finish with `add_right_comm` and `rfl`." },
  { name := "mul_comm", dir := "Multiplication",
    hint := "Induct on one factor, pairing the zero/successor lemmas you proved with the multiplication axioms.",
    moreHint := "With `induction b using MyNat.rec' with`, close `zero` via `rewrite [zero_mul, mul_zero]; rfl`. In `succ d hd`, chain `rewrite [succ_mul, ← hd, mul_succ]; rfl`." },
  { name := "one_mul", dir := "Multiplication",
    hint := "Commute the product to use the `mul_one` theorem you already proved." },
  { name := "two_mul", dir := "Multiplication",
    hint := "Write `2` as `succ 1`, then use `succ_mul` and the identity law for multiplication by `1`." },
  { name := "mul_add", dir := "Multiplication",
    hint := "Induct on any variable (`c` is cleanest) so the addition axioms fire immediately inside `b + c`.",
    moreHint := "With `induction c using MyNat.rec' with`, the `zero` case is `rewrite [add_zero, mul_zero, add_zero]; rfl`. The `succ d hd` case takes five rewrites: `rewrite [add_succ, mul_succ, hd, mul_succ, add_assoc]; rfl`." },
  { name := "add_mul", dir := "Multiplication",
    hint := "Avoid induction by commuting the outside product, applying `mul_add`, and commuting its two smaller products back.",
    moreHint := "Run `rewrite [mul_comm, mul_add]`, flip both inner copies of `c * _` with `repeat rewrite [mul_comm c]`, and close with `rfl`." },
  { name := "mul_assoc", dir := "Multiplication",
    hint := "Induct on `c` so the multiplication rules peel off the outermost factor.",
    moreHint := "In `zero`, rewrite with `mul_zero` three times. In `succ d hd`, chain `rewrite [mul_succ, mul_succ, hd, mul_add]; rfl`." },
  -- Power
  { name := "zero_pow_zero", dir := "Power",
    hint := "Apply `pow_zero`. That axiom fixes `m ^ 0 = 1` for every base, including `0`." },
  { name := "zero_pow_succ", dir := "Power",
    hint := "The exponent is a successor, so use `pow_succ`. The resulting product has a zero factor." },
  { name := "pow_one", dir := "Power",
    hint := "Expose `1` as `succ 0`, then use `pow_succ`, `pow_zero`, and the multiplicative identity." },
  { name := "one_pow", dir := "Power",
    hint := "Induct on `m`; `pow_succ` exposes the induction hypothesis in the successor case." },
  { name := "pow_two", dir := "Power",
    hint := "Unfold the exponent `2` as `succ 1`, then peel off a copy of `a` with `pow_succ`." },
  { name := "pow_add", dir := "Power",
    hint := "Induct on `n` so `add_succ` and `pow_succ` apply. The last step reassociates multiplication." },
  { name := "mul_pow", dir := "Power",
    hint := "Induct on `n`, peel off a factor of `a * b` using `pow_succ`, and rearrange the four resulting factors.",
    moreHint := "In `zero`, use `pow_zero` three times and `mul_one`. In `succ d hd`, rewrite `[pow_succ, pow_succ, pow_succ, hd]`, push brackets right with `repeat rewrite [mul_assoc]`, then `rewrite [mul_comm a (b ^ d * b), mul_assoc, mul_comm b a]; rfl`." },
  { name := "pow_pow", dir := "Power",
    hint := "Induct on `n`, rewrite `m * succ d` inside the exponent, and link the sum to a product of powers.",
    moreHint := "In `zero`, apply `rewrite [mul_zero, pow_zero, pow_zero]; rfl`. In `succ d hd`, chain `rewrite [pow_succ, hd, mul_succ, pow_add]; rfl`." },
  { name := "add_sq", dir := "Power",
    hint := "Expand all three squares into products first, distribute, and combine the two cross terms with `two_mul`.",
    moreHint := "Rewrite `pow_two` three times, use `add_right_comm` to group the right side, distribute via `rewrite [mul_add, add_mul, add_mul]`, rewrite `2 * a` with `rewrite [two_mul, add_mul]`, normalize the cross term with `mul_comm b a`, and finish with `← add_assoc` twice and `rfl`." },
  -- Implication
  { name := "exact", dir := "Implication",
    hint := "The goal in this level is one of our hypotheses. Close it with `exact h1`." },
  { name := "exact2", dir := "Implication",
    hint := "Use `rw [zero_add] at h` (twice) to simplify inside `h` instead of the goal." },
  { name := "apply", dir := "Implication",
    hint := "`apply h2` changes the goal from `y = 42` to `x = 37`, matching `h1`. Forward reasoning works too: apply `h2` directly to `h1`." },
  { name := "succ_inj", dir := "Implication",
    hint := "Work forward: rewrite inside `h` until both sides are explicit `succ` calls, then apply `succ_inj`.",
    moreHint := "Run `rewrite [four_eq_succ_three] at h` and `rewrite [← succ_eq_add_one] at h` to turn `h` into `succ x = succ 3`, then close with `exact succ_inj h`." },
  { name := "succ_inj2", dir := "Implication",
    hint := "Work backward from the goal with `apply succ_inj`, then rewrite the goal to match `h`.",
    moreHint := "After `apply succ_inj`, the goal is `succ x = succ 3`. Rewrite with `succ_eq_add_one` and `← four_eq_succ_three`, then finish with `exact h`." },
  { name := "intro", dir := "Implication",
    hint := "Start with `intro h` to assume the hypothesis and call its proof `h`." },
  { name := "intro2", dir := "Implication",
    hint := "After `intro h`, rewrite both `... + 1` terms into `succ ...` with `← succ_eq_add_one` at `h`, then apply `succ_inj`." },
  { name := "ne", dir := "Implication",
    hint := "Remember that `h2 : x ≠ y` unfolds to `x = y → False`. Feed `h1` to `h2` (either forward with `exact`, or backward with `apply`)." },
  { name := "zero_ne_one", dir := "Implication",
    hint := "Start with `intro h` to assume `0 = 1`, rewrite `1` as `succ 0` at `h`, and contradict it using `zero_ne_succ`." },
  { name := "one_ne_zero", dir := "Implication",
    hint := "Flip the goal with the `symm` tactic (or reverse `zero_ne_one` with `Ne.symm`)." },
  { name := "two_add_two_ne_five", dir := "Implication",
    hint := "Assume the equality holds, evaluate the left-hand sum, and peel off matching successors until `0` would equal a successor.",
    moreHint := "Start with `intro h`, then `rewrite [add_succ, add_succ, add_zero] at h`. Strip four layers of `succ` (`have h1 := succ_inj h` through `have h4 := succ_inj h3`) to obtain `0 = succ 0`, and close with `exact zero_ne_succ 0 h4`." },
  -- AdvAddition
  { name := "add_right_cancel", dir := "AdvAddition",
    hint := "Induct on `n` *before* calling `intro h`, so the implication stays inside the induction hypothesis.",
    moreHint := "Run `induction n using MyNat.rec' with`. In `zero`, `intro h; repeat rewrite [add_zero] at h; exact h`. In `succ d hd`, `intro h; repeat rewrite [add_succ] at h; exact hd (succ_inj h)`." },
  { name := "add_left_cancel", dir := "AdvAddition",
    hint := "Commute each sum with `add_comm n`, introduce the equality, and reuse `add_right_cancel`." },
  { name := "add_left_eq_self", dir := "AdvAddition",
    hint := "Rewrite the lone `y` on the right side of the assumption as `0 + y`, then cancel `y` on the right.",
    moreHint := "After `intro h`, target only the second `y` with `rewrite (config := { occs := .pos [2] }) [← zero_add y] at h`, then finish with `exact add_right_cancel x 0 y h`." },
  { name := "add_right_eq_self", dir := "AdvAddition",
    hint := "Rewrite with `add_comm` to turn `x + y` into `y + x`, then reuse the `add_left_eq_self` theorem you just proved." },
  { name := "add_right_eq_zero", dir := "AdvAddition",
    hint := "Split `b` into zero or a successor. The `zero` branch simplifies directly; the `succ` branch contradicts `zero_ne_succ`.",
    moreHint := "Use `cases b using MyNat.casesOn' with`. In `zero`, `intro h; rewrite [add_zero] at h; exact h`. In `succ d`, `intro h; rewrite [add_succ] at h`, build `have hf := zero_ne_succ (a + d) h.symm`, and close with `cases hf`." },
  { name := "add_left_eq_zero", dir := "AdvAddition",
    hint := "Commute the sum in the assumption, then reuse `add_right_eq_zero`." },
  -- LessOrEqual
  { name := "le_refl", dir := "LessOrEqual",
    hint := "The reason `x ≤ x` is because `x = x + 0`. Start with `refine ⟨0, ?_⟩` (type `⟨` and `⟩` as `\\<` and `\\>`)." },
  { name := "zero_le", dir := "LessOrEqual",
    hint := "Choose `x` as the gap in the definition of `0 ≤ x`; the remaining equality uses `zero_add`." },
  { name := "le_succ_self", dir := "LessOrEqual",
    hint := "Choose `1` as the gap; `succ_eq_add_one` gives the required equality." },
  { name := "le_trans", dir := "LessOrEqual",
    hint := "Extract both additive gaps from the hypotheses and add them together to build the combined gap.",
    moreHint := "Start with `obtain ⟨a, ha⟩ := hxy` and `obtain ⟨b, hb⟩ := hyz`. Supply `refine ⟨a + b, ?_⟩`, substitute via `rewrite [hb, ha]`, and close with `exact add_assoc x a b`." },
  { name := "le_zero", dir := "LessOrEqual",
    hint := "Extract the gap with `obtain ⟨y, hy⟩ := hx`. The reversed equality `hy.symm` has the shape needed by `add_right_eq_zero`." },
  { name := "le_antisymm", dir := "LessOrEqual",
    hint := "Extract both gaps, substitute one into the other, and use the zero-sum lemmas from `AdvAddition` to force the gaps to `0`.",
    moreHint := "Run `obtain ⟨a, ha⟩ := hxy` and `obtain ⟨b, hb⟩ := hyx`. Rewrite `ha` in the goal and `rewrite [ha, add_assoc] at hb`. Then get `hab : a + b = 0 := add_right_eq_self x (a + b) hb.symm` and `ha0 : a = 0 := add_right_eq_zero a b hab`, and finish with `rewrite [ha0, add_zero]; rfl`." },
  { name := "or_symm", dir := "LessOrEqual",
    hint := "We don't know which side holds yet, so start with `rcases h with hx | hy` and prove each branch separately." },
  { name := "le_total", dir := "LessOrEqual",
    hint := "Induct on `y`, split the disjunction in the induction hypothesis, and inspect whether the gap from `d` to `x` is `0` or a successor.",
    moreHint := "In `zero`, finish with `right; exact zero_le x`. In `succ d hd`, run `rcases hd with hxd | hdx`: if `x ≤ d` with gap `e`, take `left` with witness `e + 1` (`succ_eq_add_one`, `add_assoc`). If `d ≤ x` with gap `e`, split `cases e using MyNat.casesOn' with`: `zero` gives `left; exact le_succ_self d`; `succ a` gives `right` with witness `a` (`add_succ`, `succ_add`)." },
  { name := "succ_le_succ", dir := "LessOrEqual",
    hint := "Extract the gap from `hx`. Rewrite with `succ_add` and remove matching successors using `succ_inj`; keep the same gap." },
  { name := "le_one", dir := "LessOrEqual",
    hint := "Case-split on `x` (`zero` vs `succ y`), then reduce the successor branch to `le_zero`.",
    moreHint := "Use `cases x using MyNat.casesOn' with`. In `zero`, `left; rfl`. In `succ y`, `rewrite [one_eq_succ_zero] at hx`, derive `hy : y ≤ 0 := succ_le_succ y 0 hx` and `hy0 : y = 0 := le_zero y hy`, then close with `right; rewrite [hy0, one_eq_succ_zero]; rfl`." },
  { name := "le_two", dir := "LessOrEqual",
    hint := "Case-split on `x`; the successor branch reduces to `le_one`. Remember `∨` associates to the right.",
    moreHint := "In `zero`, `left; rfl`. In `succ y`, `rewrite [two_eq_succ_one] at hx`, derive `hy : y ≤ 1 := succ_le_succ y 1 hx`, and run `rcases le_one y hy with hy0 | hy1`. Since `∨` groups as `x = 0 ∨ (x = 1 ∨ x = 2)`, use `right; left` for `1` and `right; right` for `2`." },
  -- AdvMultiplication
  { name := "mul_le_mul_right", dir := "AdvMultiplication",
    hint := "Extract a gap `c` from `h`. Use `c * t` as the new gap and distribute the product." },
  { name := "mul_left_ne_zero", dir := "AdvMultiplication",
    hint := "Remember that `X ≠ 0` is notation for `X = 0 → False`. Start with `intro hb` (so `hb : b = 0`), then `apply h` to turn the goal `False` into `a * b = 0`." },
  { name := "eq_succ_of_ne_zero", dir := "AdvMultiplication",
    hint := "Use `cases a using MyNat.casesOn' with`. In the `zero` branch, contradict `ha : 0 ≠ 0` using `absurd rfl ha`. In the `succ` branch, supply the predecessor as the witness." },
  { name := "one_le_of_ne_zero", dir := "AdvMultiplication",
    hint := "Use the previous lemma with `obtain ⟨n, hn⟩ := eq_succ_of_ne_zero a ha`." },
  { name := "le_mul_right", dir := "AdvMultiplication",
    hint := "Combine `mul_left_ne_zero` and `one_le_of_ne_zero` to get `1 ≤ b`, then multiply on the right by `a` using `mul_le_mul_right 1 b a`." },
  { name := "mul_right_eq_one", dir := "AdvMultiplication",
    hint := "First deduce `x * y ≠ 0` so you can bound `x ≤ 1`, then split the two values via `le_one`.",
    moreHint := "Establish `have hne : x * y ≠ 0 := by rewrite [h]; exact one_ne_zero`, derive `hle : x ≤ x * y := le_mul_right x y hne`, rewrite with `h` at `hle`, and split `rcases le_one x hle with h0 | h1`. Rule out `h0 : x = 0` via `zero_mul` and `exact absurd h.symm one_ne_zero`." },
  { name := "mul_ne_zero", dir := "AdvMultiplication",
    hint := "Write both nonzero factors as successors, expand their product, and expose an outer `succ`.",
    moreHint := "Obtain witnesses with `obtain ⟨c, hc⟩ := eq_succ_of_ne_zero a ha` and `obtain ⟨d, hd⟩ := eq_succ_of_ne_zero b hb`. Rewrite with `hc`, `hd`, `mul_succ`, and `add_succ`, flip with `symm`, and close with `apply zero_ne_succ`." },
  { name := "mul_eq_zero", dir := "AdvMultiplication",
    hint := "Use excluded middle to split on whether `a = 0`, and if not, whether `b = 0`. If neither is zero, contradict `h`.",
    moreHint := "Run `rcases Classical.em (a = 0) with ha | ha`. Close `a = 0` with `left; exact ha`. Otherwise take `right`, split `rcases Classical.em (b = 0) with hb | hb`, and finish the nonzero case with `exact absurd h (mul_ne_zero a b ha hb)`." },
  { name := "mul_left_cancel", dir := "AdvMultiplication",
    hint := "Induct on `b` while keeping `c` general so the induction hypothesis can be instantiated at a predecessor of `c`.",
    moreHint := "Use `induction b using MyNat.rec' generalizing c with`. In `zero`, `mul_zero` at `h` lets you split `mul_eq_zero a c h.symm`. In `succ d hd`, run `cases c using MyNat.casesOn' with`: for `zero`, derive `a = 0` via `add_left_eq_zero` and contradict `ha`; for `succ e`, rewrite with `mul_succ`, cancel `a` via `add_right_cancel`, and apply `hd e`." },
  { name := "mul_right_eq_self", dir := "AdvMultiplication",
    hint := "Rewrite the lone `a` on the right side of `h` as `a * 1`, then cancel `a` on the left.",
    moreHint := "Target only the second `a` using `rewrite (config := { occs := .pos [2] }) [← mul_one a] at h`, then close with `exact mul_left_cancel a b 1 ha h`." },
  -- Algorithm
  { name := "add_left_comm", dir := "Algorithm",
    hint := "Reassociate to expose `a + b`, commute those two terms, then reassociate back." },
  { name := "add_algo1", dir := "Algorithm",
    hint := "Normalize the parentheses to the right first, then slide `b` past `c` and `d`.",
    moreHint := "Run `repeat rewrite [add_assoc]`, swap `b` past `c` with `rewrite [add_left_comm b c]`, swap `b` and `d` with `rewrite [add_comm b d]`, and close with `rfl`." },
  { name := "add_algo2", dir := "Algorithm",
    hint := "Pass `add_left_comm` and `add_comm` to `simp only [...]` to normalize both sides (omitting `add_assoc` avoids an unused-argument warning on this goal)." },
  { name := "add_algo3", dir := "Algorithm",
    hint := "Use the supplied `simp_add` tactic to expand and run the three addition rearrangement rules automatically." },
  { name := "pred", dir := "Algorithm",
    hint := "Start with `rw [← pred_succ a]` and rewrite with `h`." },
  { name := "succ_ne_zero", dir := "Algorithm",
    hint := "Assume `h : succ a = 0`, then use `is_zero` to convert the goal `False` into `True`.",
    moreHint := "Start with `intro h`, replace `False` via `rewrite [← is_zero_succ a]`, substitute `rewrite [h]`, unfold with `rewrite [is_zero_zero]`, and close with `trivial`." },
  { name := "succ_ne_succ", dir := "Algorithm",
    hint := "`succ m ≠ succ n` unfolds to `succ m = succ n → False`, so `intro hs`. Strip the successors with `succ_inj` and feed the result to `h`." },
  { name := "decide", dir := "Algorithm",
    hint := "Pass the numeral and addition rules (`ofNat_succ`, `add_succ`, `add_zero`) to `simp only [...]` to normalize the sum to successors." },
  { name := "decide2", dir := "Algorithm",
    hint := "Normalize the sum with `simp only [...]` (same three rules as the previous level), then close the constructor inequality with `decide`." },
]

private def nngWelcome : String :=
  "Welcome to the Natural Number Game!\n\n" ++
  "You will build the natural numbers from scratch, starting from `0` and\n" ++
  "`succ`, and prove theorems about addition, multiplication, powers, and\n" ++
  "inequalities, one tactic at a time.\n\n" ++
  "Each exercise file opens with an explanation; replace the `sorry` with a proof,\n" ++
  "then run `lake exe leanlings run` (or use watch mode).\n\n" ++
  "This course is a port of the Natural Number Game by Kevin Buzzard, Mohammad\n" ++
  "Pedramfar and contributors (https://github.com/leanprover-community/NNG4),\n" ++
  "used under the Apache-2.0 license. See courses/nng/NOTICE.\n"

private def nngFinal : String :=
  "Congratulations! You've completed the Natural Number Game port!\n\n" ++
  "You built ℕ from the Peano axioms and proved, among other things:\n" ++
  "  - 0 + n = n, commutativity and associativity of addition\n" ++
  "  - commutativity and associativity of multiplication, distributivity\n" ++
  "  - laws of powers\n" ++
  "  - injectivity of succ and the basic theory of ≤\n" ++
  "  - decidable equality and tactic automation (`simp only`, `simp_add`, `decide`)\n\n" ++
  "For the full interactive experience (with the original tactic descriptions and\n" ++
  "worlds not included in this port), play the original at\n" ++
  "https://adam.math.hhu.de/#/g/leanprover-community/nng4\n"

/-- The Natural Number Game: building ℕ and its basic theory from the Peano
axioms. Ported from leanprover-community/NNG4 (Apache-2.0). -/
def nng : Course :=
  mkCourse "nng" "Natural Number Game"
    "Build ℕ from scratch and prove its basic theory: 78 levels across 9 worlds."
    nngExercises (welcome := nngWelcome) (final := nngFinal)

private def algebraExercises : Array Exercise := #[
  -- Magma (1 exercise, 3 theorems)
  { name := "bool_magma", dir := "Magma",
    hint := "On `Bool`, `*` is `&&`.\n- `bool_and`: concrete values compute directly (`rfl`).\n- `bool_comm`, `bool_assoc`: `Bool` is finite (`4` pairs, `8` triples), so `decide` or `cases` checks every combination." },

  -- Semigroup (2 exercises, 6 theorems)
  { name := "assoc_basics", dir := "Semigroup",
    hint := "`mul_assoc` shifts parentheses rightward (`a * b * c = a * (b * c)`).\nUse `← mul_assoc` to shift them leftward (repeat as needed for four factors)." },
  { name := "reassoc_deep", dir := "Semigroup",
    hint := "A compound product like `a * b` or `b * c` acts as a single argument to `mul_assoc`.\nKeep factor order fixed and peel parentheses one step at a time.",
    moreHint := "- `reassoc_pair`: `rw [← mul_assoc]` treats `a * b` as the first factor.\n- `reassoc5`: `rw [mul_assoc, mul_assoc, mul_assoc]` shifts all three left-nested groups rightward.\n- `reassoc_mixed`: `rw [mul_assoc, mul_assoc]` lifts `d` past `b * c`, then reassociates the inner product." },

  -- Monoid (2 exercises, 4 theorems)
  { name := "identity_laws", dir := "Monoid",
    hint := "- `bool_one`: in `AlgebraLib/Prelude.lean`, `(1 : Bool)` is definitionally `true` (`rfl`).\n- `one_idempotent`: either `one_mul` or `mul_one` closes `(1 : M) * 1 = 1`." },
  { name := "id_unique", dir := "Monoid",
    hint := "A universal hypothesis `h : ∀ a, ...` can be instantiated at any element of `M`.\nPick an element that simplifies the product into both `e` and `1`.",
    moreHint := "- `id_unique_left`: take `have he := h 1`, then simplify `e * 1` with `rw [mul_one] at he; exact he`.\n- `id_unique_right`: take `have he := h 1`, then simplify `1 * e` with `rw [one_mul] at he; exact he`." },

  -- Group (9 exercises, 17 theorems)
  { name := "cancel_laws", dir := "Group",
    hint := "Re-associate so the element sits right beside its inverse, cancel to `1`, then drop the identity.",
    moreHint := "Use `mul_assoc` / `← mul_assoc` plus `Group.inv_mul_cancel` or `Group.mul_inv_cancel`:\n- `inv_mul_cancel_left`: `rw [← mul_assoc, Group.inv_mul_cancel, one_mul]`\n- `mul_inv_cancel_left`: `rw [← mul_assoc, Group.mul_inv_cancel, one_mul]`\n- `inv_mul_cancel_right`: `rw [mul_assoc, Group.inv_mul_cancel, mul_one]`\n- `mul_inv_cancel_right`: `rw [mul_assoc, Group.mul_inv_cancel, mul_one]`" },
  { name := "inv_one", dir := "Group",
    hint := "Specialize one of the group inverse axioms to the identity `1` and drop the multiplication by `1`.",
    moreHint := "Include the type annotation `(1 : G)` so Lean knows which group `1` lives in:\n`have h := Group.inv_mul_cancel (1 : G)`\n`rw [mul_one] at h; exact h`" },
  { name := "mul_left_cancel", dir := "Group",
    hint := "Multiply both sides of `h : a * b = a * c` on the left by `a⁻¹` to cancel `a`.",
    moreHint := "A `calc` chain from `b` to `c` introduces `a⁻¹ * a` via `one_mul` and `Group.inv_mul_cancel`:\n  `b = 1 * b = a⁻¹ * a * b = a⁻¹ * (a * b) = a⁻¹ * (a * c) = a⁻¹ * a * c = 1 * c = c`\n(or shorten with `inv_mul_cancel_left`)." },
  { name := "mul_right_cancel", dir := "Group",
    hint := "Mirror of `mul_left_cancel`: cancel the shared right factor using `c⁻¹` on the right.",
    moreHint := "Chain from `a` to `b` via `mul_one`, `Group.mul_inv_cancel`, `← mul_assoc`, `h`, `mul_assoc`, `Group.mul_inv_cancel`, and `mul_one` (or use `mul_inv_cancel_right`)." },
  { name := "inv_inv", dir := "Group",
    hint := "- `inv_inv`: both `a⁻¹⁻¹` and `a` invert `a⁻¹`.\n- `inv_inj`: apply `inv_inv` in reverse so you can rewrite with `h : a⁻¹ = b⁻¹`.",
    moreHint := "- `inv_inv`: chain `a⁻¹⁻¹ = a⁻¹⁻¹ * 1 = a⁻¹⁻¹ * (a⁻¹ * a) = a⁻¹⁻¹ * a⁻¹ * a = 1 * a = a` using `mul_one`, `Group.inv_mul_cancel`, `← mul_assoc`, `Group.inv_mul_cancel`, `one_mul`.\n- `inv_inj`: `rw [← inv_inv a, h, inv_inv]`." },
  { name := "inv_unique", dir := "Group",
    hint := "Multiply `h : a * b = 1` on the left by `a⁻¹` to show `b = a⁻¹`, then flip the equality for the second theorem.",
    moreHint := "- `eq_inv_of_mul_eq_one`: `calc` from `b` via `1 * b`, `a⁻¹ * a * b`, `a⁻¹ * (a * b)`, `a⁻¹ * 1`, `a⁻¹` (using `one_mul`, `Group.inv_mul_cancel`, `mul_assoc`, `h`, `mul_one`).\n- `inv_eq_of_mul_eq_one`: `exact (eq_inv_of_mul_eq_one a b h).symm`." },
  { name := "eq_of_mul_inv", dir := "Group",
    hint := "- `eq_of_mul_inv_eq_one`: multiply `a * b⁻¹ = 1` on the right by `b`.\n- `mul_eq_one_of_eq_inv`: substitute `h : a = b⁻¹` directly and cancel.",
    moreHint := "- `eq_of_mul_inv_eq_one`: `calc` `a = a * 1 = a * (b⁻¹ * b) = a * b⁻¹ * b = 1 * b = b` (or `rw [← inv_mul_cancel_right a b, h, one_mul]`).\n- `mul_eq_one_of_eq_inv`: `rw [h, Group.inv_mul_cancel]`." },
  { name := "self_and_conj", dir := "Group",
    hint := "Rewrite `a` as `a * 1` (or `b` as `1 * b`) to turn fixed-point equations into cancellation goals. For `conj_cancel`, look at `(g * a) * g⁻¹ * g`.",
    moreHint := "- `mul_right_eq_self`: build `h2 : a * b = a * 1` via `mul_one`, then apply `mul_left_cancel a b 1 h2`.\n- `mul_left_eq_self`: build `h2 : a * b = 1 * b` via `one_mul`, then apply `mul_right_cancel a 1 b h2`.\n- `conj_cancel`: `exact inv_mul_cancel_right (g * a) g`." },
  { name := "mul_inv_rev", dir := "Group",
    hint := "To identify `(a * b)⁻¹`, check what multiplies `a * b` on the right to give `1`, then use uniqueness of inverses.",
    moreHint := "Prove `key : (a * b) * (b⁻¹ * a⁻¹) = 1` with a `calc` chain (pass explicit arguments `← mul_assoc b b⁻¹ a⁻¹` to pair `b * b⁻¹`), then finish with `inv_eq_of_mul_eq_one (a * b) (b⁻¹ * a⁻¹) key`." },

  -- CommGroup (2 exercises, 5 theorems)
  { name := "comm_basics", dir := "CommGroup",
    hint := "- `inv_comm`: apply `CommGroup.mul_comm` to `a⁻¹` and `b⁻¹`.\n- `mul_inv`: start with `mul_inv_rev`, then swap the two inverse factors with `CommGroup.mul_comm`." },
  { name := "comm_rearrange", dir := "CommGroup",
    hint := "Use `mul_assoc` to group the two factors you want to swap, swap them with `CommGroup.mul_comm`, then restore parentheses.",
    moreHint := "Supply explicit arguments to `CommGroup.mul_comm` so `rw` rewrites the inner product:\n- `mul_left_comm`: `rw [← mul_assoc, CommGroup.mul_comm a b, mul_assoc]`\n- `mul_right_comm`: `rw [mul_assoc, CommGroup.mul_comm b c, ← mul_assoc]`\n- `mul_mul_mul_comm`: `rw [mul_assoc, mul_left_comm b c d, ← mul_assoc]`" },

  -- Division (2 exercises, 5 theorems)
  { name := "div_basics", dir := "Division",
    hint := "Unfold `/` with `div_eq : a / b = a * b⁻¹` in all three theorems, then simplify with `Group.mul_inv_cancel`, `inv_one` and `mul_one`, or `one_mul`." },
  { name := "div_cancel", dir := "Division",
    hint := "Unfold `/` with `div_eq`, then close with `mul_inv_cancel_right` (`mul_div_cancel`) and `inv_mul_cancel_right` (`div_mul_cancel`)." },

  -- Hom (3 exercises, 4 theorems)
  { name := "map_one", dir := "Hom",
    hint := "Use `1 * 1 = 1` inside `f.toFun` to show `f.toFun 1` is idempotent in `H`, then apply the fixed-point law in `H`.",
    moreHint := "Prove `h : f.toFun 1 * f.toFun 1 = f.toFun 1` using `rw [← f.map_mul, mul_one]`, then `exact mul_right_eq_self (f.toFun 1) (f.toFun 1) h`." },
  { name := "map_inv", dir := "Hom",
    hint := "Show `f.toFun a * f.toFun a⁻¹ = 1` in `H`, then invoke uniqueness of inverses.",
    moreHint := "Prove `h : f.toFun a * f.toFun a⁻¹ = 1` using `rw [← f.map_mul, Group.mul_inv_cancel, map_one]`, then `exact eq_inv_of_mul_eq_one (f.toFun a) (f.toFun a⁻¹) h`." },
  { name := "map_div", dir := "Hom",
    hint := "- `map_mul_inv`: split with `f.map_mul`, then apply `map_inv`.\n- `map_div`: unfold both `/` occurrences with `div_eq, div_eq`, then apply `map_mul_inv`." },

  -- Ring (8 exercises, 17 theorems)
  { name := "add_cancel", dir := "Ring",
    hint := "Replay the multiplicative inverse and cancellation moves additively using the qualified `Ring.*` axioms.",
    moreHint := "- `add_neg_cancel`: `rw [Ring.add_comm, Ring.neg_add_cancel]`.\n- `add_left_cancel`: mirror `mul_left_cancel` with a `calc` chain inserting `-a + a` via `Ring.zero_add`, `Ring.neg_add_cancel`, `Ring.add_assoc`, and `h`.\n- `add_right_cancel`: `rw [Ring.add_comm a c, Ring.add_comm b c] at h` then `exact add_left_cancel c a b h`." },
  { name := "neg_unique", dir := "Ring",
    hint := "Each theorem mirrors a `Group` law in additive notation (`inv_one`, `inv_inv`, `inv_eq_of_mul_eq_one`, `mul_inv_rev`). Remember `(0 : R)` when specializing to zero.",
    moreHint := "- `neg_zero`: `have h := Ring.neg_add_cancel (0 : R); rw [Ring.add_zero] at h; exact h`.\n- `neg_neg`: `calc` from `- -a` inserting `-a + a = 0` via `Ring.add_zero`, `Ring.neg_add_cancel`, `← Ring.add_assoc`, `Ring.zero_add`.\n- `neg_eq_of_add_eq_zero`: `calc` from `-a` to `b` inserting `0 = a + b` via `h`.\n- `neg_add`: show `(a + b) + (-b + -a) = 0` (using `← Ring.add_assoc b (-b) (-a)` and `add_neg_cancel`), then apply `neg_eq_of_add_eq_zero`." },
  { name := "zero_mul", dir := "Ring",
    hint := "Use `0 + 0 = 0` together with distributivity to build an equation where the target cancels against itself.",
    moreHint := "- `zero_mul`: prove `h : 0 * a + 0 * a = 0 * a + 0` via `rw [← Ring.right_distrib, Ring.add_zero, Ring.add_zero]`, then `exact add_left_cancel (0 * a) (0 * a) 0 h`.\n- `mul_zero`: same idea with `← Ring.left_distrib`." },
  { name := "neg_mul", dir := "Ring",
    hint := "Add `a * b` to `-a * b` (respectively `a * -b`), factor with distributivity to get `0`, then invoke uniqueness of additive inverses.",
    moreHint := "- `neg_mul`: prove `h : a * b + -a * b = 0` via `rw [← Ring.right_distrib, add_neg_cancel, zero_mul]`, then `exact (neg_eq_of_add_eq_zero (a * b) (-a * b) h).symm`.\n- `mul_neg`: mirror with `← Ring.left_distrib` and `mul_zero`." },
  { name := "neg_mul_neg", dir := "Ring",
    hint := "Pull both minus signs outside the product with `neg_mul` and `mul_neg`, then cancel double negation with `neg_neg`." },
  { name := "mul_add_mul", dir := "Ring",
    hint := "Apply `Ring.left_distrib` first so the outer grouping matches `a * c + b * c + (a * d + b * d)`, then expand each term with `Ring.right_distrib`." },
  { name := "sub_basics", dir := "Ring",
    hint := "Unfold subtraction with `sub_eq : a - b = a + -b`, then apply `add_neg_cancel` (`sub_self`) or `neg_zero` and `Ring.add_zero` (`sub_zero`)." },
  { name := "sub_distrib", dir := "Ring",
    hint := "Unfold `-` with `sub_eq`, distribute (`Ring.left_distrib` / `Ring.right_distrib`), pull out the minus sign (`mul_neg` / `neg_mul`), and fold back with `← sub_eq`." },

  -- CommRing (1 exercise, 2 theorems)
  { name := "comm_ring", dir := "CommRing",
    hint := "- `mul_rotate`: group `b * c` with `mul_assoc`, then apply `CommRing.mul_comm`.\n- `sq_expand`: expand with `mul_add_mul`, then swap the `b * a` term with `CommRing.mul_comm b a`." },

  -- Field (6 exercises, 8 theorems)
  { name := "mul_inv_cancel", dir := "Field",
    hint := "- `mul_inv_cancel`: pass `a` and `ha` directly to `Field.mul_inv_cancel`.\n- `inv_mul_cancel`: commute the product with `CommRing.mul_comm`, then reuse `mul_inv_cancel a ha`." },
  { name := "field_inv_one", dir := "Field",
    hint := "Like `inv_one` in `Group`, except you must first prove the side condition `(1 : F) ≠ 0` from `Field.zero_ne_one`.",
    moreHint := "Build `have h1 : (1 : F) ≠ 0 := fun h => Field.zero_ne_one h.symm`, specialize `have h := Field.mul_inv_cancel (1 : F) h1`, then `rw [one_mul] at h; exact h`." },
  { name := "inv_ne_zero", dir := "Field",
    hint := "Recall `x ≠ 0` means `x = 0 → False`. Assume `a⁻¹ = 0` and contradict `Field.zero_ne_one` via `a * a⁻¹ = 1`.",
    moreHint := "`intro h`, take `have hc := Field.mul_inv_cancel a ha`, run `rw [h, mul_zero] at hc` to turn `hc` into `0 = 1`, then `exact Field.zero_ne_one hc`." },
  { name := "mul_ne_zero", dir := "Field",
    hint := "Assume `a * b = 0`. Since `a ≠ 0`, invert `a` with `a⁻¹` to deduce `b = 0`, contradicting `hb`.",
    moreHint := "`intro hab; apply hb`, then `calc` `b = 1 * b = a⁻¹ * a * b = a⁻¹ * (a * b) = a⁻¹ * 0 = 0` using `one_mul`, `inv_mul_cancel a ha`, `mul_assoc`, `hab`, and `mul_zero`." },
  { name := "mul_eq_zero", dir := "Field",
    hint := "Split on whether `a = 0` using `Classical.em` (`by_cases ha : a = 0` works too). For `mul_self_eq_zero`, case-split `mul_eq_zero a a h`.",
    moreHint := "- `mul_eq_zero`: `cases Classical.em (a = 0) with` `| inl ha => exact Or.inl ha` and inside `inr ha`, split `Classical.em (b = 0)` and close `inr hb` with `exact absurd h (mul_ne_zero a b ha hb)`.\n- `mul_self_eq_zero`: `cases mul_eq_zero a a h with | inl ha => exact ha | inr ha => exact ha`." },
  { name := "field_mul_left_cancel", dir := "Field",
    hint := "Multiply both sides on the left by `a⁻¹`, just like `Group/mul_left_cancel`, passing `ha : a ≠ 0` when canceling.",
    moreHint := "Mirror `Group/mul_left_cancel` with a `calc` chain from `b` to `c`, replacing `Group.inv_mul_cancel` with `inv_mul_cancel a ha`." },
]

private def algebraWelcome : String :=
  "Welcome to Abstract Algebra!\n\n" ++
  "Following Bourbaki, you'll climb the algebraic hierarchy one axiom at a time:\n" ++
  "magma, semigroup, monoid, group, commutative group, then rings and fields,\n" ++
  "proving 71 theorems across 36 exercises (10 units) from the axioms alone.\n\n" ++
  "Everything is built from scratch in core Lean (no Mathlib): the structures live\n" ++
  "in `AlgebraLib`, and each exercise bundles 1-4 related theorems that hold in\n" ++
  "*every* structure of that kind. Replace each `sorry` with a proof.\n\n" ++
  "Naming: axioms shared across classes keep their qualified names, like\n" ++
  "`Group.inv_mul_cancel`, `CommGroup.mul_comm`, `Ring.add_assoc`, and\n" ++
  "`Field.mul_inv_cancel`. Unqualified axioms exported into `Algebra` are\n" ++
  "`mul_assoc`, `one_mul`, `mul_one`, plus definition lemmas `div_eq` and `sub_eq`.\n" ++
  "Earlier exercise theorems are also in scope unqualified inside `Algebra`.\n" ++
  "Use `#check` to inspect a theorem and `lake exe leanlings guide` for context.\n\n" ++
  "This course assumes the proof tactics from `intro`, especially `rw`, `calc`,\n" ++
  "`intro`, `exact`, `have`, `cases`, and `Classical.em`. If those are new to you,\n" ++
  "do the `intro` course first (`lake exe leanlings course intro`).\n"

private def algebraFinal : String :=
  "Congratulations! You've climbed the algebraic hierarchy from magmas to fields,\n" ++
  "proving all 71 theorems across 36 exercises from the axioms alone: cancellation,\n" ++
  "uniqueness and laws of inverses, homomorphism properties, the sign rules of\n" ++
  "rings, and that a field has no zero divisors.\n"

/-- Abstract algebra a la Bourbaki: a from-scratch climb up the algebraic
hierarchy, magmas through fields, proving each level from its axioms. -/
def algebra : Course :=
  mkCourse "algebra" "Abstract Algebra"
    "Climb the Bourbaki hierarchy, magma to field: 36 exercises (71 theorems) across 10 units."
    algebraExercises (welcome := algebraWelcome) (final := algebraFinal)

private def analysisExercises : Array Exercise := #[
  -- Setoid (3 exercises, 3 theorems)
  { name := "r_refl", dir := "Setoid",
    hint := "Unfold `PreRat.r`: the goal is an equation whose two sides are identical." },
  { name := "r_symm", dir := "Setoid",
    hint := "Unfold `PreRat.r` in `h` and in the goal. The goal is `h` read from right to left." },
  { name := "r_trans", dir := "Setoid",
    hint := "The hypotheses mention `b` while the goal does not. Scale the goal by `b.den` (which is nonzero by `b.den_pos`), chain the two cross-multiplication equations, then cancel `b.den`.",
    moreHint := "Start with `unfold PreRat.r at *`.\nCancel `b.den` backwards with `apply Int.eq_of_mul_eq_mul_right (a := b.den) (by have := b.den_pos; omega)` (note: in core Lean the cancelled factor is the implicit parameter named `a`).\nThen finish with a `calc` chain reordering factors via `Int.mul_right_comm` so `hab` and `hbc` rewrite in:\n  a.num * c.den * b.den = a.num * b.den * c.den = (b.num * a.den) * c.den = b.num * c.den * a.den = (c.num * b.den) * a.den = c.num * a.den * b.den\n(or close the scaled equation directly with `grind`)." },

  -- WellDef (3 exercises, 5 theorems)
  { name := "ops_resp", dir := "WellDef",
    hint := "For each operation (`add`, `mul`, `neg`), unfold `PreRat.r` and the operation in both hypotheses and goal, then check the resulting integer polynomial identity.",
    moreHint := "Using `simp only` collapses structure field projections cleanly (unlike `unfold`, which leaves raw `{ num := ..., den := ... }.num` terms):\n- `add_resp`: `simp only [PreRat.r, PreRat.add] at *; grind`\n- `mul_resp`: `simp only [PreRat.r, PreRat.mul] at *; grind`\n- `neg_resp`: `simp only [PreRat.r, PreRat.neg] at *; grind`" },
  { name := "lt_imp", dir := "WellDef",
    hint := "Expose the cross-multiplication equations from `hac` and `hbd`, scale the strict inequality `h` by the positive denominators `c.den * d.den`, rearrange both sides to share the factor `a.den * b.den`, and cancel it.",
    moreHint := "First expose the integer equations so `grind` sees them:\n  have hac' : a.num * c.den = c.num * a.den := hac\n  have hbd' : b.num * d.den = d.num * b.den := hbd\n  unfold PreRat.ltAux at *\nScale `h` by `c.den * d.den`:\n  have key := Int.mul_lt_mul_of_pos_right h (Int.mul_pos c.den_pos d.den_pos)\nProve two `grind` equations moving `a.den * b.den` to the right:\n  a.num * b.den * (c.den * d.den) = (c.num * d.den) * (a.den * b.den)\n  b.num * a.den * (c.den * d.den) = (d.num * c.den) * (a.den * b.den)\nRewrite both into `key`, then cancel with `(Int.mul_lt_mul_right (Int.mul_pos a.den_pos b.den_pos)).mp key`." },
  { name := "le_imp", dir := "WellDef",
    hint := "Follow the exact scaling strategy of `lt_imp`, replacing strict inequality scaling/cancellation with the non-strict versions.",
    moreHint := "Expose `hac' : a.num * c.den = c.num * a.den := hac` and `hbd' : b.num * d.den = d.num * b.den := hbd`, and `unfold PreRat.leAux at *`.\nScale with `Int.mul_le_mul_of_nonneg_right h (Int.le_of_lt (Int.mul_pos c.den_pos d.den_pos))`.\nRewrite both sides with the same two `grind` equations as `lt_imp`:\n  a.num * b.den * (c.den * d.den) = (c.num * d.den) * (a.den * b.den)\n  b.num * a.den * (c.den * d.den) = (d.num * c.den) * (a.den * b.den)\nCancel the positive factor with `(Int.mul_le_mul_right (Int.mul_pos a.den_pos b.den_pos)).mp key`." },

  -- Rat (4 exercises, 14 theorems)
  { name := "add_laws", dir := "Rat",
    hint := "Reduce each rational to a fraction representative via quotient induction (`MyRat.ind`), compute the operations with the `_mk` lemmas, cross-multiply with `mk_eq`, and close the integer equation. For `add_zero`, combine laws you already proved above.",
    moreHint := "Introduce representatives with `induction x using ind with | _ a b hb =>` (fresh names for `y`, `z`). Then:\n- `add_comm`: `rw [add_mk, add_mk, mk_eq]; grind`\n- `add_assoc`: three `ind`s, then four `add_mk`s: `rw [add_mk, add_mk, add_mk, add_mk, mk_eq]; grind`\n- `zero_add`: `rw [zero_def, add_mk, mk_eq]; grind`\n- `add_zero`: no representatives needed: `rw [MyRat.add_comm, MyRat.zero_add]`\n- `neg_add_cancel`: `rw [neg_mk, add_mk, zero_def, mk_eq]; grind`\n- `neg_neg`: `rw [neg_mk, neg_mk, mk_eq]; grind` (`omega` does not close `- -a * b = a * b`)." },
  { name := "mul_laws", dir := "Rat",
    hint := "Same quotient-induction pattern as `add_laws`, now using the multiplication computation lemma. Derive `mul_one` from `mul_comm` and `one_mul` without reopening the quotient.",
    moreHint := "Introduce representatives with `induction x using ind with | _ a b hb =>`. Then:\n- `mul_comm`: `rw [mul_mk, mul_mk, mk_eq]; grind`\n- `mul_assoc`: three `ind`s, `rw [mul_mk, mul_mk, mul_mk, mul_mk, mk_eq]; grind`\n- `one_mul`: `rw [one_def, mul_mk, mk_eq]; grind`\n- `mul_one`: no representatives needed: `rw [MyRat.mul_comm, MyRat.one_mul]`\n- `mul_zero`: `rw [zero_def, mul_mk, mk_eq]; grind`" },
  { name := "distrib", dir := "Rat",
    hint := "Prove `left_distrib` on three fraction representatives. Derive `right_distrib` algebraically from `left_distrib` and `mul_comm` (give `mul_comm` explicit arguments when selecting specific products).",
    moreHint := "- `left_distrib`: introduce three representatives with `ind`, then rewrite inner sum before outer product on the left and both products before sum on the right:\n  `rw [add_mk, mul_mk, mul_mk, mul_mk, add_mk, mk_eq]; grind`\n- `right_distrib`: commute the outer product, distribute, then commute the two inner products with explicit arguments:\n  `rw [MyRat.mul_comm, MyRat.left_distrib, MyRat.mul_comm z x, MyRat.mul_comm z y]`" },
  { name := "mul_inv_cancel", dir := "Rat",
    hint := "Pick a representative `mk a b hb` and first deduce `a ≠ 0` from `hx : x ≠ 0`. Then unfold the inverse and connect the numerator's sign and absolute value back to `a`.",
    moreHint := "Start with `induction x using ind with | _ a b hb =>`.\nDerive `ha : a ≠ 0` by contradiction:\n  have ha : a ≠ 0 := by intro h; apply hx; rw [h, zero_def, mk_eq]; omega\nThen compute the product with `rw [inv_mk_of_ne hb ha, mul_mk, one_def, mk_eq]`.\nGive `grind` the integer identity connecting `Int.sign` and `Int.natAbs`:\n  have sa := Int.sign_mul_natAbs a\n  grind" },

  -- RatOrder (8 exercises, 15 theorems)
  { name := "order_basics", dir := "RatOrder",
    hint := "Choose fraction representatives via `MyRat.ind` and reduce `<`, `≤`, and `=` to integer cross-multiplications (`lt_mk`, `le_mk`, `mk_eq`).",
    moreHint := "After introducing representatives with `induction x using ind with | _ a b hb =>`:\n- `lt_irrefl`: `rw [lt_mk]; omega`\n- `lt_trichotomy`: two `ind`s, then `simp only [lt_mk, mk_eq]; omega`\n- `le_refl`: `rw [le_mk]; omega`" },
  { name := "trans", dir := "RatOrder",
    hint := "Clear denominators on all three representatives (`mk a b hb`, `mk c d hd`, `mk e f hf`). Scale both inequalities by the missing positive denominators so their middle terms match, chain them, then cancel `d`.",
    moreHint := "In `lt_trans` (three `ind`s, then `rw [lt_mk] at *`):\n  have h1 := Int.mul_lt_mul_of_pos_right hxy hf\n  have h2 := Int.mul_lt_mul_of_pos_right hyz hb\nProve `c * b * f = c * f * b` (`by grind`) and rewrite `h1`, then chain with `Int.lt_trans h1 h2 : a * d * f < e * d * b`.\nRewrite both sides to `a * f * d` and `e * b * d` (`by grind`), and cancel `d` with `(Int.mul_lt_mul_right hd).mp`.\nIn `le_trans`, replace `lt_mk` with `le_mk`, `Int.mul_lt_mul_of_pos_right` with `Int.mul_le_mul_of_nonneg_right` (passing `Int.le_of_lt hf` and `Int.le_of_lt hb`), `Int.lt_trans` with `Int.le_trans`, and `Int.mul_lt_mul_right` with `Int.mul_le_mul_right`." },
  { name := "add_order", dir := "RatOrder",
    hint := "For `add_lt_add_left` and `add_le_add_left`, expand both sums and isolate the common term from a scaled copy of `h`. For `mul_pos`, determine the signs of the numerators from `0 < x` and `0 < y`.",
    moreHint := "- `add_lt_add_left`: three `ind`s (`a b hb`, `c d hd`, `e f hf`), `rw [add_mk, add_mk, lt_mk]`, `rw [lt_mk] at h`. Scale `h` by `b * b` via `Int.mul_lt_mul_of_pos_right h (Int.mul_pos hb hb)`. Prove two `grind` equations isolating the shared term `a * d * (b * f)` on each side:\n    (a * d + c * b) * (b * f) = a * d * (b * f) + c * f * (b * b)\n    (a * f + e * b) * (b * d) = a * d * (b * f) + e * d * (b * b)\n  Rewrite both and close with `omega`.\n- `add_le_add_left`: same two `grind` equations, scaling with `Int.mul_le_mul_of_nonneg_right h (Int.le_of_lt (Int.mul_pos hb hb))`.\n- `mul_pos`: two `ind`s, `rw [zero_def, lt_mk] at hx hy`, `rw [mul_mk, zero_def, lt_mk]`. Deduce `0 < a` and `0 < c` by `omega`, combine with `Int.mul_pos`, then `omega`." },
  { name := "abs_basics", dir := "RatOrder",
    hint := "Compute `|mk a b hb|` with `abs_mk` and check the resulting `natAbs` facts (moving `Int.natAbs_mul` across the cast to `Int` via `push_cast`).",
    moreHint := "- `abs_nonneg`: `ind`, then `rw [abs_mk, zero_def, le_mk]; omega`.\n- `abs_neg`: `ind`, then `rw [neg_mk, abs_mk, abs_mk, mk_eq, Int.natAbs_neg]`.\n- `abs_mul`: two `ind`s, then `rw [mul_mk, abs_mk, abs_mk, abs_mk, mul_mk, mk_eq, Int.natAbs_mul]; push_cast; grind`." },
  { name := "abs_add_le", dir := "RatOrder",
    hint := "On representatives `mk a b hb` and `mk c d hd`, separate the proof into two steps: first prove the unscaled integer inequality `((a * d + c * b).natAbs : Int) ≤ a.natAbs * d + c.natAbs * b`, then scale by the positive factor `b * d`.",
    moreHint := "After `ind` on `x` and `y`, run `rw [add_mk, abs_mk, abs_mk, abs_mk, add_mk, le_mk]`.\nInside `have key : ((a * d + c * b).natAbs : Int) ≤ (a.natAbs : Int) * d + (c.natAbs : Int) * b := by`:\n  1. `have tri := Int.natAbs_add_le (a * d) (c * b)`\n  2. `rw [Int.natAbs_mul, Int.natAbs_mul] at tri`\n  3. Cast `tri` to `Int` using `exact_mod_cast tri` (then `push_cast`)\n  4. Rewrite `(d.natAbs : Int) = d` and `(b.natAbs : Int) = b` (each proved by `omega` using `hd`, `hb`).\nFinally scale `key` by `b * d`: `exact Int.mul_le_mul_of_nonneg_right key (Int.le_of_lt (Int.mul_pos hb hd))`." },
  { name := "abs_lt", dir := "RatOrder",
    hint := "Compute representatives `mk a b hb` and `mk c d hd` and split on the sign of `a` (`0 ≤ a` vs `a < 0`) so `(a.natAbs : Int)` can be eliminated.",
    moreHint := "Two `ind`s, then `simp only [abs_mk, neg_mk, lt_mk, Int.neg_mul]`.\nSplit with `by_cases h : 0 ≤ a`:\n- Branch `0 ≤ a`: prove `(a.natAbs : Int) = a` by `omega`, rewrite `(a.natAbs : Int) * d` to `a * d`, record `have h2 : 0 ≤ a * d := Int.mul_nonneg h (Int.le_of_lt hd)`, and finish with `omega`.\n- Branch `¬ 0 ≤ a`: prove `(a.natAbs : Int) = -a` by `omega`, rewrite with `Int.neg_mul` to get `-(a * d)`, record `have h2 : a * d < 0 := Int.mul_neg_of_neg_of_pos (by omega) hd`, and finish with `omega`." },
  { name := "archimedean", dir := "RatOrder",
    hint := "For a representative `mk a b hb`, pick a natural number strictly above `|a|`. Since `1 ≤ b`, multiplying by `b` can only make that bound larger.",
    moreHint := "After `induction x using ind with | _ a b hb =>`, supply `refine ⟨a.natAbs + 1, ?_⟩`.\nUnfold with `rw [ofInt_def, lt_mk]`.\nRecord the monotonicity step:\n  have step : ((a.natAbs : Int) + 1) * 1 ≤ ((a.natAbs : Int) + 1) * b :=\n    Int.mul_le_mul_of_nonneg_left (by omega) (by omega)\nFinish with `push_cast; omega`." },
  { name := "exists_between", dir := "RatOrder",
    hint := "For `x = mk a b hb` and `y = mk c d hd` with `x < y`, try their midpoint `(x + y) / 2` written directly as a single fraction. Check both strict inequalities by scaling `a * d < c * b` by a positive denominator.",
    moreHint := "Two `ind`s and `rw [lt_mk] at h`. Use the midpoint witness:\n  refine ⟨mk (a * d + c * b) (2 * (b * d)) (by have := Int.mul_pos hb hd; omega), ?_, ?_⟩\nFor `x < z`: `rw [lt_mk]`, scale `h` by `hb` (`Int.mul_lt_mul_of_pos_right h hb`), align `a * d * b = a * b * d` (`by grind`), rewrite both sides with `grind` equations:\n  a * (2 * (b * d)) = a * b * d + a * b * d\n  (a * d + c * b) * b = a * b * d + c * b * b\nand close with `omega`.\nFor `z < y`: mirror by scaling `h` by `hd`." },

  -- Cauchy (5 exercises, 6 theorems)
  { name := "const_isCauchy", dir := "Cauchy",
    hint := "The difference of any two terms in a constant sequence is `0`, so any threshold (e.g. `0`) works. Unfold `constSeq` before applying subtraction lemmas.",
    moreHint := "Introduce `ε` and `hε`, then `refine ⟨0, fun m n _ _ => ?_⟩`.\nBecause `rw [MyRat.sub_self]` cannot match `constSeq q m - constSeq q n`, unfold first with `simp only [constSeq]`.\nThen `rw [MyRat.sub_self, MyRat.abs_zero]; exact hε`." },
  { name := "add_isCauchy", dir := "Cauchy",
    hint := "Split `ε` in half (`δ + δ = ε`). Extract a threshold for `f` and one for `g` at tolerance `δ`, take their `max`, regroup the difference, and apply the triangle inequality.",
    moreHint := "Run `obtain ⟨δ, hδ, hδδ⟩ := MyRat.exists_half hε`, then `obtain ⟨Nf, hNf⟩ := hf δ hδ` and `obtain ⟨Ng, hNg⟩ := hg δ hδ`.\nWitness `Nat.max Nf Ng` and pass thresholds with `Nat.le_trans (Nat.le_max_left _ _) hm` (and `Nat.le_max_right`).\nBeta-reduce the goal lambda with `show |(f m + g m) - (f n + g n)| < ε` (or `dsimp only`).\nChain in a `calc` block:\n- `= |(f m - f n) + (g m - g n)|` via `rw [MyRat.add_sub_add]`\n- `≤ |f m - f n| + |g m - g n|` via `MyRat.abs_add_le _ _`\n- `< δ + δ` via `MyRat.add_lt_add t1 t2`\n- `= ε` via `hδδ`." },
  { name := "neg_isCauchy", dir := "Cauchy",
    hint := "Negation does not change distances, so you can reuse `hf`'s threshold directly without splitting `ε`.",
    moreHint := "Obtain `⟨N, hN⟩ := hf ε hε` and witness `N`.\nBeta-reduce the goal lambda with `show |(-f m) - (-f n)| < ε` (or `dsimp only`).\nRewrite with `rw [MyRat.neg_sub_neg, MyRat.abs_sub_comm]` and close with `exact hN m n hm hn`." },
  { name := "equiv_refl_symm", dir := "Cauchy",
    hint := "Neither proof needs to split `ε`. For `equiv_refl`, every difference is `0`. For `equiv_symm`, reuse the threshold from `h` and swap the order of subtraction inside `|·|`.",
    moreHint := "- `equiv_refl`: `intro ε hε; refine ⟨0, fun n _ => ?_⟩; rw [MyRat.sub_self, MyRat.abs_zero]; exact hε`\n- `equiv_symm`: `intro ε hε; obtain ⟨N, hN⟩ := h ε hε; refine ⟨N, fun n hn => ?_⟩; rw [MyRat.abs_sub_comm]; exact hN n hn`" },
  { name := "equiv_trans", dir := "Cauchy",
    hint := "Split `ε` in half (`δ + δ = ε`), take the `max` of the two thresholds from `hfg` and `hgh`, and connect `f n` to `h n` through `g n` using the triangle inequality.",
    moreHint := "Run `obtain ⟨δ, hδ, hδδ⟩ := MyRat.exists_half hε`, extract `⟨N1, hN1⟩ := hfg δ hδ` and `⟨N2, hN2⟩ := hgh δ hδ`, and take `refine ⟨Nat.max N1 N2, fun n hn => ?_⟩`.\nProject `n` bounds with `Nat.le_trans (Nat.le_max_left _ _) hn` and `Nat.le_max_right`.\nFinish with `calc |f n - h n| ≤ |f n - g n| + |g n - h n| := MyRat.abs_sub_le _ _ _` then `_ < δ + δ := MyRat.add_lt_add h1 h2` and `_ = ε := hδδ`." },

  -- Real (3 exercises, 12 theorems)
  { name := "add_laws", dir := "Real",
    hint := "Choose Cauchy-sequence representatives with `MyReal.ind`, reduce each real operation to a pointwise sequence operation, and apply the matching `MyRat` law at every index `n`. Prove `add_zero` from earlier laws without reopening the quotient.",
    moreHint := "After `induction x using MyReal.ind with | _ f hf =>` (and `y`, `z` as needed), finish via `exact eq_of_equiv (equiv_of_eq (fun n => ...))`:\n- `add_comm`: `rw [add_mk, add_mk]`, pointwise `MyRat.add_comm _ _`\n- `add_assoc`: four `add_mk`s, pointwise `MyRat.add_assoc _ _ _`\n- `zero_add`: `rw [zero_def, add_mk]`, pointwise `MyRat.zero_add _`\n- `add_zero`: no quotient induction: `rw [MyReal.add_comm, MyReal.zero_add]`\n- `neg_add_cancel`: `rw [neg_mk, add_mk, zero_def]`, pointwise `MyRat.neg_add_cancel _`" },
  { name := "mul_laws", dir := "Real",
    hint := "Lift the `MyRat` multiplicative and distributive laws through `MyReal.ind` and `mul_mk` just like `add_laws`. Derive `mul_one` from `mul_comm` and `one_mul` without reopening the quotient.",
    moreHint := "Use `induction ... using MyReal.ind with | _ f hf =>` and finish with `exact eq_of_equiv (equiv_of_eq (fun n => ...))`:\n- `mul_comm`: `rw [mul_mk, mul_mk]`, pointwise `MyRat.mul_comm _ _`\n- `mul_assoc`: four `mul_mk`s, pointwise `MyRat.mul_assoc _ _ _`\n- `one_mul`: `rw [one_def, mul_mk]`, pointwise `MyRat.one_mul _`\n- `mul_one`: no quotient induction: `rw [MyReal.mul_comm, MyReal.one_mul]`\n- `left_distrib`: `rw [add_mk, mul_mk, mul_mk, mul_mk, add_mk]`, pointwise `MyRat.left_distrib _ _ _`" },
  { name := "ofRat_hom", dir := "Real",
    hint := "Expand every `ofRat` as a constant Cauchy sequence (`ofRat_def`), compute the real operation on the right side, and check that both sides define the same rational at every index `n`.",
    moreHint := "- `ofRat_add`: `rw [ofRat_def, ofRat_def, ofRat_def, add_mk]` (three `ofRat_def`s!), then `exact eq_of_equiv (equiv_of_eq (fun n => rfl))`.\n- `ofRat_mul`: same with `mul_mk`." },

  -- Capstone (2 exercises, 2 theorems)
  { name := "ofRat_pos", dir := "Capstone",
    hint := "Unfold `<` to `IsPos`, strip `- 0`, rewrite `ofRat q` as a constant sequence, and witness the eventual positive lower bound directly.",
    moreHint := "Run `rw [lt_def, sub_zero, ofRat_def, isPos_mk]`.\nA constant sequence at `q` is eventually `≥ q` from index `0`: `exact ⟨q, hq, 0, fun n _ => by simp only [constSeq]; exact MyRat.le_refl q⟩` (`simp only [constSeq]` is needed to reduce `constSeq q n` to `q`)." },
  { name := "cauchy_seq_converges", dir := "Capstone",
    hint := "Split `ε` in half (`δ + δ = ε`) and take `N` from the Cauchy proof `hf` at tolerance `δ`. Compute a representative of `ofRat ε - |ofRat (f k) - mk f hf|`; half the tolerance bounds the Cauchy difference and leaves a positive margin `δ`.",
    moreHint := "1. `obtain ⟨δ, hδ, hδδ⟩ := MyRat.exists_half hε` and `obtain ⟨N, hN⟩ := hf δ hδ`; `refine ⟨N, fun k hk => ?_⟩`.\n2. Beta-reduce `<` and the lambda in one shot: `show IsPos (ofRat ε - |ofRat (f k) - mk f hf|)` (using `rw [lt_def]` alone leaves `(fun k => ofRat (f k)) k` unreduced; follow with `dsimp only` if you do).\n3. Unfold both `ofRat` terms and operations: `rw [ofRat_def, ofRat_def, sub_mk, abs_mk, sub_mk, isPos_mk]` (notice `ofRat_def` twice!).\n4. Witness margin `δ` and threshold `N`: `refine ⟨δ, hδ, N, fun n hn => ?_⟩`.\n5. Evaluate constants and fold addition with negation: `simp only [constSeq]; rw [← MyRat.sub_eq]`.\n6. Record `have hb : |f k - f n| ≤ δ := MyRat.le_of_lt (hN k n hk hn)`, then `rw [MyRat.le_sub_iff, ← hδδ]; exact MyRat.add_le_add_left δ hb`." },

  -- Metric (2 exercises, 2 theorems)
  { name := "tendsto_const", dir := "Metric",
    hint := "Any threshold (such as `0`) works: the distance from a point to itself is `0`, which is below any embedded positive rational.",
    moreHint := "Start with `intro ε hε; refine ⟨0, fun n _ => ?_⟩`.\nRewrite with `rw [dist_self]` to get `0 < MyReal.ofRat ε`, and close with `exact MyReal.ofRat_pos hε`." },
  { name := "converges_isCauchySeq", dir := "Metric",
    hint := "Split `ε` into `η + η` and take the convergence threshold `N` at tolerance `η`. Pass between `x m` and `x n` through the limit `L` using the metric triangle inequality.",
    moreHint := "Obtain `⟨η, hη, hηη⟩ := MyRat.exists_half hε` and `⟨N, hN⟩ := h η hη`; take `refine ⟨N, fun m n hm hn => ?_⟩`.\nFinish with a `calc` chain:\n- `dist (x m) (x n) ≤ dist (x m) L + dist L (x n)` (`dist_triangle _ _ _`)\n- `< MyReal.ofRat η + MyReal.ofRat η` (`MyReal.add_lt_add (hN m hm) (by rw [dist_comm]; exact hN n hn)`)\n- `= MyReal.ofRat ε` (`by rw [← MyReal.ofRat_add, hηη]`)." },

  -- RealField (1 exercise, 1 theorem)
  { name := "mul_inv_cancel", dir := "RealField",
    hint := "Pick a representative `f` of `x`. Because `x ≠ 0`, `f` is not null and is eventually bounded away from `0` by some positive `q` past a threshold `N`. Past `N`, every term `f n` is nonzero and cancels with `(f n)⁻¹`.",
    moreHint := "1. `induction x using MyReal.ind with | _ f hf =>`\n2. `have hnn : ¬ CauSeq.Null ⟨f, hf⟩ := fun h => hx (mk_eq_zero_iff.mpr h)`\n3. `obtain ⟨q, hq, N, hN⟩ := CauSeq.apart hnn`\n4. `rw [inv_mk_of_not_null hnn, mul_mk, one_def]; apply eq_of_equiv; intro ε hε; refine ⟨N, fun n hn => ?_⟩`\n5. `have hf0 : f n ≠ 0 := MyRat.ne_zero_of_pos_abs hq (hN n hn)`\n6. Beta-reduce the lambda with `show |f n * (f n)⁻¹ - constSeq 1 n| < ε` (or `dsimp only`), then `simp only [constSeq]` so `rw` matches `1`.\n7. `rw [MyRat.mul_inv_cancel (f n) hf0, MyRat.sub_self, MyRat.abs_zero]; exact hε`" },

  -- Complete (4 exercises, 4 theorems)
  { name := "approx", dir := "Complete",
    hint := "Pick a Cauchy-sequence representative `f` for `x`. By `cauchy_seq_converges`, the terms `f k` eventually lie within `ε` of `x`; pick one of them.",
    moreHint := "Start with `induction x using MyReal.ind with | _ f hf =>`.\nGet a threshold via `obtain ⟨N, hN⟩ := cauchy_seq_converges f hf ε hε`.\nWitness `f N` with `refine ⟨f N, ?_⟩`, flip the difference with `rw [MyReal.abs_sub_comm]`, and close with `exact hN N (Nat.le_refl N)`." },
  { name := "approx_isCauchy", dir := "Complete",
    hint := "Split `ε` across three pieces: a quarter for each approximation error (`q m` to `x m`, and `x n` to `q n`) and a half for `|x m - x n|`. Take the `max` of the `tolSeq` threshold and `hx`'s threshold, then move the rational goal into `MyReal` to chain the triangle inequality.",
    moreHint := "1. Split twice: `obtain ⟨η, hη, hηη⟩ := MyRat.exists_half hε` and `obtain ⟨μ, hμ, hμμ⟩ := MyRat.exists_half hη`.\n2. Thresholds: `obtain ⟨K0, hK0⟩ := tolSeq_lt hμ` and `obtain ⟨K1, hK1⟩ := hx η hη`; witness `Nat.max K0 K1`.\n3. Note `dist` on `MyReal` is definitionally `|a - b|`. Build:\n   - `hAm : |x m - ofRat (q m)| < ofRat μ` (and `hAn` similarly) via `MyReal.lt_trans (hqspec m) (ofRat_lt (hK0 m ...))`\n   - `hB : |x m - x n| < ofRat η` from `hK1 m n ...`\n4. Move the goal into ℝ: `rw [← ofRat_lt_iff, ofRat_abs, ofRat_sub]`.\n5. Chain `abs_sub_le` through `x m` and `x n` (using `abs_sub_comm` on `|ofRat (q m) - x m|`), apply `MyReal.add_lt_add`, and combine the right side with `rw [← ofRat_add, ← ofRat_add]`, `congr 1`, `MyRat.add_comm η μ`, `← MyRat.add_assoc`, `hμμ`, `hηη`." },
  { name := "tendsto_of_approx", dir := "Complete",
    hint := "Split `ε` in half (`η + η = ε`): one half for the approximation error `|x k - ofRat (q k)|`, one half for the limit distance `|ofRat (q k) - L|`. Combine with the triangle inequality.",
    moreHint := "1. `obtain ⟨η, hη, hηη⟩ := MyRat.exists_half hε`\n2. `obtain ⟨K0, hK0⟩ := tolSeq_lt hη` and `obtain ⟨K1, hK1⟩ := hq η hη`; witness `Nat.max K0 K1`.\n3. Replace `dist` with absolute value via `show |x k - L| < ofRat ε`.\n4. `calc |x k - L| ≤ |x k - ofRat (q k)| + |ofRat (q k) - L|` (`abs_sub_le _ _ _`), `< ofRat η + ofRat η` (`MyReal.add_lt_add` using `MyReal.lt_trans (hqspec k) (ofRat_lt (hK0 k ...))` and `hK1 k ...`), `= ofRat ε` (`by rw [← ofRat_add, hηη]`)." },
  { name := "complete", dir := "Complete",
    hint := "For each index `k`, use classical choice on `approx (x k) (tolSeq_pos k)` to build a rational sequence `q` approximating `x` within `tolSeq k`. Show `q` is Cauchy, take its real `mk q _` as the candidate limit, and transfer convergence back to `x`.",
    moreHint := "No new epsilon estimate is needed:\n  intro x hx\n  let q : ℕ → MyRat := fun k => Classical.choose (MyReal.approx (x k) (tolSeq_pos k))\n  have hqspec : ∀ k, |x k - ofRat (q k)| < ofRat (tolSeq k) :=\n    fun k => Classical.choose_spec (MyReal.approx (x k) (tolSeq_pos k))\n  have hqcauchy : IsCauchy q := approx_isCauchy hx hqspec\n  exact ⟨mk q hqcauchy, tendsto_of_approx hqspec (cauchy_seq_converges q hqcauchy)⟩" }
]

private def analysisWelcome : String :=
  "Welcome to Real Analysis from Scratch!\n\n" ++
  "You will construct the rational and real numbers with supplied core-Lean libraries,\n" ++
  "and develop their theory through Cauchy sequences toward the completeness of ℝ.\n\n" ++
  "The path: construct ℚ as a quotient of fractions (proving the equivalence\n" ++
  "relation and that the operations are well defined), develop its arithmetic\n" ++
  "and order theory (absolute value, the Archimedean property, density), build Cauchy\n" ++
  "sequences, and assemble ℝ as their quotient.\n\n" ++
  "Two ideas recur. (1) A statement about ℚ reduces, via `mk_eq` and the\n" ++
  "computation lemmas, to one about integers that `grind` (polynomial equations) or\n" ++
  "`omega` (linear arithmetic) closes. (2) A statement about ℝ reduces, via the\n" ++
  "quotient, to one about its Cauchy-sequence representatives, often pointwise to the\n" ++
  "ℚ fact you already proved.\n\n" ++
  "Each world's unit notes (`lake exe leanlings guide`) introduce its idea and list\n" ++
  "the lemmas it needs; each exercise states the theorem (or a small group of related\n" ++
  "laws) and at most a sentence of strategy. Choosing the tools is the exercise. Use\n" ++
  "`#check` to read a lemma and `exact?` to search; `lake exe leanlings hint` gives a\n" ++
  "light nudge (add `--more` for detailed steps and exact lemmas).\n" ++
  "Replace the `sorry` with a proof, then run `lake exe leanlings run` (or use watch mode).\n" ++
  "This is an advanced course: bring the tactics from Intro plus confidence with\n" ++
  "fractions, inequalities, and epsilon arguments. The guides introduce quotients.\n" ++
  "The imports supply proved infrastructure for operations, bounds, and inverses;\n" ++
  "your exercises prove the selected steps connecting them to completeness.\n"

private def analysisFinal : String :=
  "Congratulations! You completed the construction course for ℚ and ℝ.\n\n" ++
  "Along the way you proved:\n" ++
  "  - that cross-multiplication is an equivalence relation, and that +, *, -, <,\n" ++
  "    ≤ respect it, so they descend to the quotient ℚ;\n" ++
  "  - the arithmetic and order theory of ℚ: algebraic laws (including inverse\n" ++
  "    cancellation), trichotomy, the triangle inequality, the Archimedean\n" ++
  "    property, and density;\n" ++
  "  - that constant, sum, and negation sequences are Cauchy, and that `CauchyEquiv`\n" ++
  "    is an equivalence relation;\n" ++
  "  - the ring theory of ℝ, built as the quotient of Cauchy sequences, with ℚ\n" ++
  "    embedded as the constant sequences;\n" ++
  "  - completeness over ℚ: every Cauchy sequence of rationals converges, in ℝ,\n" ++
  "    to the real number it represents;\n" ++
  "  - the basics of abstract metric spaces (with ℝ as an instance): every\n" ++
  "    convergent sequence is Cauchy, proved from the axioms alone;\n" ++
  "  - that every nonzero real satisfies the inverse law `x * x⁻¹ = 1`;\n" ++
  "  - and Cauchy completeness of ℝ: every Cauchy sequence of reals converges,\n" ++
  "    proved by rational approximation.\n\n" ++
  "Together with the supplied proved infrastructure, these results give a\n" ++
  "Cauchy-complete metric model of the reals, with commutative-ring operations\n" ++
  "and inverses for nonzero elements.\n"

/-- Real analysis from scratch: construct ℚ and ℝ (via Cauchy sequences) in core
Lean, then develop their theory. -/
def analysis : Course :=
  mkCourse "analysis" "Real Analysis from Scratch"
    "Construct ℚ, then ℝ via Cauchy sequences (no Mathlib): 35 exercises (64 theorems) across 10 worlds."
    analysisExercises (welcome := analysisWelcome) (final := analysisFinal)

def courses : Array Course := #[intro, nng, algebra, analysis]

/-- Qualified exercise ids must be unique within each course; otherwise progress
tracking would be ambiguous again. -/
private def hasUniqueExerciseIds (course : Course) : Bool :=
  course.exercises.all fun exercise =>
    (course.exercises.filter (·.id == exercise.id)).size == 1

#guard courses.all hasUniqueExerciseIds

/-- The course used when none is selected or a stored selection is invalid. -/
def defaultCourse : Course := intro

/-- Find a course by its id. -/
def getCourse (id : String) : Option Course :=
  courses.find? (·.id == id)

end Leanlings.Config
