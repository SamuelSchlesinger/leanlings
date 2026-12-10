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
    hint := "Each type needs a value of that type:\n- `Nat`: numbers like 0, 1, 42\n- `String`: nonempty text in quotes like \"hello\"\n- `Bool`: true or false" },
  { name := "basics3", dir := "01_basics",
    hint := "Use `++` to concatenate strings, e.g. \"Hi, \" ++ \"world!\".\nUse `s!\"...{variable}...\"` for string interpolation." },
  { name := "basics4", dir := "01_basics",
    hint := "Boolean operators combine Bool values.\nWhat does AND (&&) do? What does OR (||) do? What does NOT (!) do?\nThink through the truth table for each operator." },

  -- 02_definitions
  { name := "defs1", dir := "02_definitions",
    hint := "Use `#eval` in your editor (or `lake env lean <file>`) to compute values.\nFor example, try `#eval 2 ^ 4` to see what it prints." },
  { name := "defs2", dir := "02_definitions",
    hint := "A function takes parameters before the return type.\nWhat expression using the parameter gives its square?" },
  { name := "defs3", dir := "02_definitions",
    hint := "The `let` keyword creates a local name for a value.\nKeep successive `let` lines and the final return expression aligned in the same column." },

  -- 03_functions
  { name := "functions1", dir := "03_functions",
    hint := "How would you multiply a number by 3? There are several ways." },
  { name := "functions2", dir := "03_functions",
    hint := "Use both parameters in the function body. Remember `/` binds tighter than `+`,\nso parenthesize the sum before dividing by 2." },
  { name := "functions3", dir := "03_functions",
    hint := "For `doubler` and `isZero`, `fun n =>` is already written: fill in only the body.\nFor `tripler`, replace `sorry` with a whole function using `·` (e.g. `(· + 1)`)." },
  { name := "functions4", dir := "03_functions",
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
    hint := "The accumulator starts empty and builds up the result via a `where` helper.\nWhen moving the head `h` onto the accumulator `acc`, cons it onto the front." },
  { name := "recursion4", dir := "07_recursion",
    hint := "Drop `:=` and match each constructor: `.num n`, `.add a b`, `.mul a b`.\nFor recursive constructors, call the function on both sub-expressions." },

  -- 08_proving_code
  { name := "proving1", dir := "08_proving_code",
    hint := "`rfl` proves that two expressions are equal when they\nreduce by definition to the same value." },
  { name := "proving2", dir := "08_proving_code",
    hint := "Use `rfl` when both sides match by definition (`triple_0` and `triple_def`).\nFor `zero_add`, `0 + n` is not definitionally `n`; try `omega`.\nFor `double_add`, unfold `double` first (e.g. `simp [double]`), then run `omega`." },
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
    hint := "The first theorem holds by definition; try `rfl`.\nFor the second, induct on `n` with `zero` and `succ k ih` cases.\nIn the `succ` branch, `unfold myAdd` exposes the recursive equation, then `rw [ih]`." },
  { name := "induction2", dir := "11_induction",
    hint := "Induct on `l1` with `nil` and `cons h t ih`.\nSimplify with `myLength`, use the induction hypothesis `ih`, and rearrange addition\nwith `Nat.add_assoc` (or finish the arithmetic with `omega`)." },

  -- 12_typeclasses
  { name := "typeclasses1", dir := "12_typeclasses",
    hint := "Implement `toString` by pattern matching on each `Color` constructor.\nDrop `:=` if writing `| .red => ...` clauses directly under `toString`." },
  { name := "typeclasses2", dir := "12_typeclasses",
    hint := "For `beq`, match both `Suit` arguments together (e.g. `| .hearts, .hearts => true`),\nwith a wildcard `| _, _ => false` at the end.\nTo test `describe` with `#eval`, write `Describable.describe` or `open Describable in`." },

  -- 13_quiz
  { name := "quiz1", dir := "13_quiz",
    hint := "Work through the numbered parts in order (drop `:=` for equational `|` clauses).\nFor `science_ne_history`, `a ≠ b` means `a = b → False` (`intro h; nomatch h`).\nFor `genre_cases`, `match g with` works inside `by` using `exact` on each branch, or without `by`." },

  -- 14_do_notation
  { name := "do1", dir := "14_do_notation",
    hint := "Use `←` (or `<-`) to extract values from `Option` in a `do` block.\nIf any step returns `none`, the whole block returns `none`." },
  { name := "do2", dir := "14_do_notation",
    hint := "Chain `checkPositive` and `checkSmall` inside the `do` block with `←`.\n`Except` short-circuits on `.error message`; a successful value ends in `.ok`." },
  { name := "do3", dir := "14_do_notation",
    hint := "Use `let mut` for a mutable variable and `for x in l do` to iterate.\nInside `do`, you can write a one-armed `if cond then stmt` with no `else`." },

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
    hint := "For `myContains`, compare the head with the target and recurse on the tail.\nFor `myDedup`, keep each value's last occurrence: drop `h` if it appears in the tail `t`." },

  -- 17_arrays
  { name := "arrays1", dir := "17_arrays",
    hint := "`.map` transforms each element. `.foldl` combines elements\nleft-to-right with an accumulator. `.filter` keeps elements matching a predicate." },
  { name := "arrays2", dir := "17_arrays",
    hint := "Use `Id.run do` with a `for` loop and `Array.push`.\nFor `myReverse`, iterate `i` over `List.range a.size` and index backwards from `a.size - 1`." },

  -- 18_namespaces
  { name := "ns1", dir := "18_namespaces",
    hint := "Define `square` and `cube` inside `namespace MyMath`.\nUse `open MyMath in` before the body of `sumOfPowers` to call them without prefix." },
  { name := "ns2", dir := "18_namespaces",
    hint := "Drop `:=` to match `[]` and `h :: t` directly.\nCompare each head element against `x` with `==` and recurse on `t`." },

  -- 19_quiz2
  { name := "quiz2", dir := "19_quiz2",
    hint := "Combine `do` notation, mutable loops, and polymorphic recursion.\nFor `sumOfSquares`, remember `List.range n` starts at 0 and ends at `n - 1`." },

  -- 20_exists
  { name := "exists1", dir := "20_exists",
    hint := "In tactic mode, supply a witness and proof with `exact ⟨witness, proof⟩` (or `refine ⟨witness, ?_⟩`).\nFor `exists_greater`, what number is always strictly greater than `n`?" },
  { name := "exists2", dir := "20_exists",
    hint := "Destructure `h` with `let ⟨n, hn⟩ := h` to get the witness `n` and its proof `hn`.\nIn `exists_left`, take the first half of the conjunction with `hn.left`.\nIn `exists_shift`, pick `n + 1` as the new witness and supply a pair of proofs for `m > 0 ∧ P m`." },

  -- 21_cases_have
  { name := "cases1", dir := "21_cases_have",
    hint := "For `And`, `cases` gives you both components (`| intro left right =>`).\nFor `Or`, `cases` splits into two branches (`| inl ... =>` and `| inr ... =>`)." },
  { name := "have1", dir := "21_cases_have",
    hint := "`have` introduces an intermediate fact: `have name : Type := proof`.\nBuild the final goal step by step." },
  { name := "cases2", dir := "21_cases_have",
    hint := "`cases` on a `Nat` gives `zero` and `succ`.\n`cases` on a `Bool` gives `true` and `false`.\nUse `<;>` to run a tactic on all subgoals at once." },

  -- 22_calc
  { name := "calc1", dir := "22_calc",
    hint := "Keep each `_ = ...` step indented on its own line, e.g.:\n  calc f 5\n      _ = ... := by rw [h1]\n      _ = ... := by rw [h2]\n      _ = 11  := by rfl" },
  { name := "calc2", dir := "22_calc",
    hint := "Keep each `_ = ...` or `_ ≤ ...` step indented on its own line.\nJustify equality steps with `rw` (or a direct proof) and inequality steps with `exact` (or a proof term without `by`)." },

  -- 23_classical
  { name := "classical1", dir := "23_classical",
    hint := "`Classical.em P` gives `P ∨ ¬P` for any proposition `P`.\n`apply Classical.byContradiction` changes goal `P` into `¬P → False`." },
  { name := "classical2", dir := "23_classical",
    hint := "For the constructive direction, introduce `¬Q` and `P` directly.\nFor the classical direction and `not_or_of_imp`, split on `Classical.em` with `cases`." },

  -- 24_nat_proofs
  { name := "nat1", dir := "24_nat_proofs",
    hint := "Try `omega`, or close each goal directly with a `Nat` lemma (`Nat.add_comm`, `Nat.add_assoc`, `Nat.zero_add`, `Nat.add_zero`)." },
  { name := "nat2", dir := "24_nat_proofs",
    hint := "`omega` handles linear arithmetic inequalities.\nYou can also apply `Nat.le_trans`, `Nat.add_le_add_right`, and `Nat.le_antisymm`." },
  { name := "nat3", dir := "24_nat_proofs",
    hint := "For `sumTo_formula`, use `induction n with` and a `calc` chain in the `succ` branch\nusing `Nat.mul_add`, `ih`, `Nat.add_mul`, and `Nat.mul_comm`.\n`sumTo_mono` unfolds directly with `simp [sumTo]` (no induction needed)." },

  -- 25_list_proofs
  { name := "list1", dir := "25_list_proofs",
    hint := "`simp` knows the standard `List` lemmas listed in the header.\nFor extra practice, try proving each goal by `induction` on the first list." },
  { name := "list2", dir := "25_list_proofs",
    hint := "`simp` closes `map_length`, `map_id'`, and `reverse_length` directly.\nFor extra practice, try proving `map_length` and `map_id'` by `induction l with`." },
  { name := "list3", dir := "25_list_proofs",
    hint := "Induct on the first list argument.\nIn each branch, `simp [myAppend]` unfolds your definition; add `ih` in the `cons` case." },

  -- 26_final_quiz
  { name := "quiz3", dir := "26_final_quiz",
    hint := "For functions: drop `:=` and match `.leaf` and `.node l v r` (`(.node .leaf 1 .leaf).depth = 1`).\nFor induction proofs: `induction t with` and simplify using both `ihl` and `ihr`.\nFor `size_zero_iff_leaf`: `constructor`, then `cases t` with `simp [size] at h` in the forward direction." }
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
  "  lake exe leanlings watch   -- auto-check on save\n" ++
  "  lake exe leanlings hint    -- get a hint for the current exercise\n" ++
  "  lake exe leanlings guide   -- open the course guide\n"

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
    "Programming and theorem proving fundamentals: 70 exercises across 27 units."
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
    hint := "Use `rewrite (config := { occs := .pos [2] }) [two_eq_succ_one]` to unfold the second `2` first, so `add_succ` applies. On the right side, unfold `4` with `four_eq_succ_three` and `three_eq_succ_two`." },
  -- Addition
  { name := "zero_add", dir := "Addition",
    hint := "Use `induction n using MyNat.rec' with` and the `zero` / `succ d hd` branches shown in the exercise. In the step, `add_succ` exposes `0 + d` so `hd` applies." },
  { name := "succ_add", dir := "Addition",
    hint := "Induct on `b` (the right input of `+`), so `add_zero` and `add_succ` match on both sides." },
  { name := "add_comm", dir := "Addition",
    hint := "Induction on `a` or `b` both work here. Pair `add_zero` with `zero_add` in the base case, and `add_succ` with `succ_add` in the step." },
  { name := "add_assoc", dir := "Addition",
    hint := "Remember that `a + b + c` means `(a + b) + c`. Induct on `c` so `add_zero` and `add_succ` simplify the outermost sum on both sides." },
  { name := "add_right_comm", dir := "Addition",
    hint := "Reassociate to expose `b + c`, commute those two terms, then put the parentheses back." },
  -- Multiplication
  { name := "mul_one", dir := "Multiplication",
    hint := "Rewrite `1` as `succ 0`; `mul_succ` exposes multiplication by zero and one final addition." },
  { name := "zero_mul", dir := "Multiplication",
    hint := "Induct on `m`. In the successor case, `mul_succ` exposes the smaller product from the induction hypothesis." },
  { name := "succ_mul", dir := "Multiplication",
    hint := "Induct on `b` so `mul_succ` applies on both sides. After using the induction hypothesis, rearrange the additions." },
  { name := "mul_comm", dir := "Multiplication",
    hint := "Induct on one factor. Pair `mul_zero` with `zero_mul` in the base case and `mul_succ` with `succ_mul` in the step." },
  { name := "one_mul", dir := "Multiplication",
    hint := "Commute the product to use the `mul_one` theorem you already proved." },
  { name := "two_mul", dir := "Multiplication",
    hint := "Write `2` as `succ 1`, then use `succ_mul` and the identity law for multiplication by `1`." },
  { name := "mul_add", dir := "Multiplication",
    hint := "You can do induction on any of the three variables, though `c` is the cleanest. Can you do the inductive step in 5 rewrites only?" },
  { name := "add_mul", dir := "Multiplication",
    hint := "Commute the outside product to expose `c * (a + b)`, use `mul_add`, then commute its two smaller products." },
  { name := "mul_assoc", dir := "Multiplication",
    hint := "Induct on `c`. The successor case uses `mul_succ` and `mul_add` to expose the smaller equality." },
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
    hint := "Induct on `n`. After `pow_succ` and the induction hypothesis, rearrange the four factors with associativity and targeted commutativity." },
  { name := "pow_pow", dir := "Power",
    hint := "Induct on `n`. Use `mul_succ` in the exponent and your earlier `pow_add` theorem." },
  { name := "add_sq", dir := "Power",
    hint := "First replace each square with a product using `pow_two`. Distribute, then use `two_mul` to combine the two cross terms." },
  -- Implication
  { name := "exact", dir := "Implication",
    hint := "The goal in this level is one of our hypotheses. Close it with `exact h1`." },
  { name := "exact2", dir := "Implication",
    hint := "Use `rw [zero_add] at h` (twice) to simplify inside `h` instead of the goal." },
  { name := "apply", dir := "Implication",
    hint := "`apply h2` changes the goal from `y = 42` to `x = 37`, matching `h1`. Forward reasoning works too: apply `h2` directly to `h1`." },
  { name := "succ_inj", dir := "Implication",
    hint := "Get `h` into the form `succ x = succ 3` first: rewrite `4` with `four_eq_succ_three` at `h`, then turn `x + 1` into `succ x` using `← succ_eq_add_one`." },
  { name := "succ_inj2", dir := "Implication",
    hint := "After `apply succ_inj`, rewrite the goal `succ x = succ 3` to `x + 1 = 4` using `succ_eq_add_one` and `← four_eq_succ_three`." },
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
    hint := "Introduce the equality assumption, simplify the sum with `add_succ` and `add_zero`, then strip matching successors with `succ_inj` until `0` would equal a successor." },
  -- AdvAddition
  { name := "add_right_cancel", dir := "AdvAddition",
    hint := "Induct on `n` *before* running `intro h`, so the implication stays inside the induction hypothesis. In the step, rewrite with `add_succ` at `h` and strip a `succ` with `succ_inj`." },
  { name := "add_left_cancel", dir := "AdvAddition",
    hint := "Commute each sum with `add_comm n`, introduce the equality, and reuse `add_right_cancel`." },
  { name := "add_left_eq_self", dir := "AdvAddition",
    hint := "Introduce `h`, then turn *only* the right-hand `y` into `0 + y` using `rewrite (config := { occs := .pos [2] }) [← zero_add y] at h`. Now cancel `y` on the right." },
  { name := "add_right_eq_self", dir := "AdvAddition",
    hint := "Rewrite with `add_comm` to turn `x + y` into `y + x`, then reuse the `add_left_eq_self` theorem you just proved." },
  { name := "add_right_eq_zero", dir := "AdvAddition",
    hint := "Split `b` with `cases b using MyNat.casesOn' with`. The `zero` branch simplifies with `add_zero`; in the `succ` branch, `add_succ` produces a successor equal to `0`, contradicting `zero_ne_succ` (close the resulting `False` with `cases`)." },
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
    hint := "Unpack both hypotheses with `obtain ⟨a, ha⟩ := hxy` and `obtain ⟨b, hb⟩ := hyz`, then try `a + b` as the combined gap." },
  { name := "le_zero", dir := "LessOrEqual",
    hint := "Extract the gap with `obtain ⟨y, hy⟩ := hx`. The reversed equality `hy.symm` has the shape needed by `add_right_eq_zero`." },
  { name := "le_antisymm", dir := "LessOrEqual",
    hint := "Extract the two additive gaps from `hxy` and `hyx`. Substitute one into the other; `add_right_eq_self` and `add_right_eq_zero` force each gap to be `0`." },
  { name := "or_symm", dir := "LessOrEqual",
    hint := "We don't know which side holds yet, so start with `rcases h with hx | hy` and prove each branch separately." },
  { name := "le_total", dir := "LessOrEqual",
    hint := "Induct on `y` using `MyNat.rec'`. In the successor branch, split the disjunction in the induction hypothesis with `rcases`. Extract the additive gap; in the second branch, split that gap with `cases` into `0` or a successor." },
  { name := "succ_le_succ", dir := "LessOrEqual",
    hint := "Extract the gap from `hx`. Rewrite with `succ_add` and remove matching successors using `succ_inj`; keep the same gap." },
  { name := "le_one", dir := "LessOrEqual",
    hint := "Split `x` into zero or a successor. In the successor case, unfold `1` with `one_eq_succ_zero` and apply `succ_le_succ` to reduce to `le_zero`." },
  { name := "le_two", dir := "LessOrEqual",
    hint := "Split `x` into zero or a successor. The successor case reduces to `le_one`; remember that the final disjunction groups to the right." },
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
    hint := "First use `have` to deduce `x * y ≠ 0` from `h` and `one_ne_zero`. Then apply `le_mul_right` and rewrite with `h` to obtain `x ≤ 1`, which splits via `le_one`." },
  { name := "mul_ne_zero", dir := "AdvMultiplication",
    hint := "Start with `obtain ⟨m, hm⟩ := eq_succ_of_ne_zero a ha`, then obtain a successor witness for `b` too." },
  { name := "mul_eq_zero", dir := "AdvMultiplication",
    hint := "After `rcases Classical.em (a = 0) with ha | ha`, close the `a = 0` branch with `left`. In the `a ≠ 0` branch, split `b = 0` similarly and use `mul_ne_zero` to contradict `h`." },
  { name := "mul_left_cancel", dir := "AdvMultiplication",
    hint := "Induct on `b` while keeping `c` general with `induction b using MyNat.rec' generalizing c with`. In the `zero` branch, apply `mul_eq_zero`. In the `succ` branch, split `c` using `MyNat.casesOn'`." },
  { name := "mul_right_eq_self", dir := "AdvMultiplication",
    hint := "Rewrite only the right-hand `a` to `a * 1` using `rewrite (config := { occs := .pos [2] }) [← mul_one a] at h`, then cancel `a` with `mul_left_cancel`." },
  -- Algorithm
  { name := "add_left_comm", dir := "Algorithm",
    hint := "Reassociate to expose `a + b`, commute those two terms, then reassociate back." },
  { name := "add_algo1", dir := "Algorithm",
    hint := "Start with `repeat rw [add_assoc]` to push all the brackets to the right." },
  { name := "add_algo2", dir := "Algorithm",
    hint := "Pass `add_left_comm` and `add_comm` to `simp only [...]` to normalize both sides (omitting `add_assoc` avoids an unused-argument warning on this goal)." },
  { name := "add_algo3", dir := "Algorithm",
    hint := "Use the supplied `simp_add` tactic to expand and run the three addition rearrangement rules automatically." },
  { name := "pred", dir := "Algorithm",
    hint := "Start with `rw [← pred_succ a]` and rewrite with `h`." },
  { name := "succ_ne_zero", dir := "Algorithm",
    hint := "Start with `intro h` (so the goal is `False`). Then replace `False` via `rw [← is_zero_succ a]`, rewrite with `h`, and unfold `is_zero 0` using `is_zero_zero`." },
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
  -- Magma
  { name := "bool_and", dir := "Magma",
    hint := "On `Bool`, `*` is `&&`, so `true * false` reduces directly to `false` by computation (`rfl`)." },
  { name := "bool_comm", dir := "Magma",
    hint := "`Bool` has only two values (`4` pairs total), so `decide` or a `cases` split checks every combination." },
  { name := "bool_assoc", dir := "Magma",
    hint := "Finite truth-table check again: `decide` handles all 8 triples." },
  -- Semigroup
  { name := "reassoc", dir := "Semigroup",
    hint := "Associativity (`mul_assoc`) shifts parentheses rightward; remember `a * b` can be a single argument." },
  { name := "reassoc_back", dir := "Semigroup",
    hint := "Use `mul_assoc` in reverse (`← mul_assoc`) to shift parentheses leftward." },
  { name := "reassoc_pair", dir := "Semigroup",
    hint := "Match `mul_assoc` with `a * b` as the first factor, applied in the reverse direction." },
  { name := "assoc_symm", dir := "Semigroup",
    hint := "One use of `← mul_assoc` (or `(mul_assoc a b c).symm`) reverses the axiom." },
  { name := "reassoc5", dir := "Semigroup",
    hint := "Peel the left-grouped parentheses rightward step by step with `mul_assoc`." },
  { name := "reassoc_mixed", dir := "Semigroup",
    hint := "Apply `mul_assoc` first with `b * c` as the middle factor, then once more inside the result." },
  -- Monoid
  { name := "id_unique_left", dir := "Monoid",
    hint := "Instantiate `h` at `1` (`have he := h 1`), then simplify the right side `e * 1`." },
  { name := "id_unique_right", dir := "Monoid",
    hint := "Instantiate `h` at `1`, then simplify `1 * e` with `one_mul`." },
  { name := "one_idempotent", dir := "Monoid",
    hint := "Either identity law (`one_mul` or `mul_one`) applies directly." },
  { name := "bool_one", dir := "Monoid",
    hint := "In `AlgebraLib/Prelude.lean`, the identity for `&&` on `Bool` is definitionally `true`." },
  -- Group
  { name := "inv_mul_cancel_left", dir := "Group",
    hint := "Re-associate so `a⁻¹` and `a` are grouped together, then apply `Group.inv_mul_cancel`." },
  { name := "mul_inv_cancel_left", dir := "Group",
    hint := "Re-associate to pair `a` with `a⁻¹`, then apply `Group.mul_inv_cancel`." },
  { name := "inv_mul_cancel_right", dir := "Group",
    hint := "Group the trailing `b⁻¹` and `b` with `mul_assoc`, then cancel." },
  { name := "mul_inv_cancel_right", dir := "Group",
    hint := "Group the trailing `b` and `b⁻¹` with `mul_assoc`, then cancel." },
  { name := "inv_one", dir := "Group",
    hint := "Specialize `Group.inv_mul_cancel (1 : G)` and simplify with `mul_one` (or `Group.mul_inv_cancel (1 : G)` with `one_mul`). Include the `: G` annotation." },
  { name := "mul_left_cancel", dir := "Group",
    hint := "Multiply both sides on the left by `a⁻¹`. A `calc` chain from `b` through `a⁻¹ * (a * b)` (or using `inv_mul_cancel_left`) works." },
  { name := "mul_right_cancel", dir := "Group",
    hint := "Mirror of `mul_left_cancel`: cancel the shared right factor using `c⁻¹` on the right (or `mul_inv_cancel_right`)." },
  { name := "inv_inv", dir := "Group",
    hint := "Both `a⁻¹⁻¹` and `a` undo `a⁻¹`: start a `calc` chain inserting `a⁻¹ * a = 1`, or cancel `a⁻¹` on the right via `mul_right_cancel`." },
  { name := "inv_inj", dir := "Group",
    hint := "Use `inv_inv` backwards to expose `a⁻¹⁻¹` on the left, rewrite with `h`, and simplify." },
  { name := "eq_inv_of_mul_eq_one", dir := "Group",
    hint := "Multiply `h : a * b = 1` on the left by `a⁻¹` (a short `calc` chain from `b` to `a⁻¹`)." },
  { name := "inv_eq_of_mul_eq_one", dir := "Group",
    hint := "Apply `eq_inv_of_mul_eq_one` and reverse the equality with `.symm`." },
  { name := "mul_inv_rev", dir := "Group",
    hint := "Show `(a * b) * (b⁻¹ * a⁻¹) = 1`, then finish with `inv_eq_of_mul_eq_one`." },
  { name := "eq_of_mul_inv_eq_one", dir := "Group",
    hint := "Multiply on the right by `b`, or rewrite `a` using `← inv_mul_cancel_right a b` and `h`." },
  { name := "mul_eq_one_of_eq_inv", dir := "Group",
    hint := "Substitute `h` for `a`, then apply the matching inverse axiom." },
  { name := "mul_right_eq_self", dir := "Group",
    hint := "Rewrite the right side of `h` as `a * 1` via `mul_one`, then cancel `a` with `mul_left_cancel`." },
  { name := "mul_left_eq_self", dir := "Group",
    hint := "Rewrite the right side of `h` as `1 * b` via `one_mul`, then cancel `b` with `mul_right_cancel`." },
  { name := "conj_cancel", dir := "Group",
    hint := "Either reassociate `g⁻¹ * g` and cancel, or apply `inv_mul_cancel_right (g * a) g` directly." },
  -- CommGroup
  { name := "mul_inv", dir := "CommGroup",
    hint := "Start with `mul_inv_rev`, then use `CommGroup.mul_comm`." },
  { name := "mul_left_comm", dir := "CommGroup",
    hint := "Group `a * b` with `← mul_assoc`, pass explicit arguments to `CommGroup.mul_comm a b`, then re-associate back." },
  { name := "mul_right_comm", dir := "CommGroup",
    hint := "Group `b * c`, apply `CommGroup.mul_comm b c`, then restore left grouping." },
  { name := "inv_comm", dir := "CommGroup",
    hint := "Apply `CommGroup.mul_comm` directly to `a⁻¹` and `b⁻¹`." },
  { name := "mul_mul_mul_comm", dir := "CommGroup",
    hint := "Bring `b`, `c`, `d` into `a * (b * (c * d))` via `mul_assoc`, then reuse `mul_left_comm b c d` (or commute `b` and `c` manually)." },
  -- Division
  { name := "div_self", dir := "Division",
    hint := "Unfold `/` with `div_eq`, then cancel the inverse pair." },
  { name := "div_one", dir := "Division",
    hint := "Unfold `/` with `div_eq` and simplify using `inv_one`." },
  { name := "one_div", dir := "Division",
    hint := "Unfold `/` with `div_eq`, then drop the leading `1`." },
  { name := "mul_div_cancel", dir := "Division",
    hint := "Unfold `/` with `div_eq`; `mul_inv_cancel_right` then finishes the goal." },
  { name := "div_mul_cancel", dir := "Division",
    hint := "Unfold `/` with `div_eq`; `inv_mul_cancel_right` then finishes the goal." },
  -- Hom
  { name := "map_one", dir := "Hom",
    hint := "Show `f.toFun 1 * f.toFun 1 = f.toFun 1` using `← f.map_mul` and `mul_one`.\nThen apply `mul_right_eq_self` (or `mul_left_cancel` against `f.toFun 1 * 1`)." },
  { name := "map_inv", dir := "Hom",
    hint := "Show `f.toFun a * f.toFun a⁻¹ = 1` using `← f.map_mul`, `Group.mul_inv_cancel`, and `map_one`.\nThen apply inverse uniqueness (`eq_inv_of_mul_eq_one`) in `H`." },
  { name := "map_mul_inv", dir := "Hom",
    hint := "Split with `f.map_mul`, then simplify the inverse factor with `map_inv`." },
  { name := "map_div", dir := "Hom",
    hint := "Unfold both `/`s with `div_eq`, then finish with `map_mul_inv` (or `f.map_mul, map_inv`)." },
  -- Ring
  { name := "add_neg_cancel", dir := "Ring",
    hint := "The axiom `Ring.neg_add_cancel` gives `-a + a = 0`; use `Ring.add_comm` first." },
  { name := "add_left_cancel", dir := "Ring",
    hint := "Add `-a` on the left of both sides in a `calc` chain, matching `mul_left_cancel` using `Ring.zero_add`, `Ring.add_assoc`, and `Ring.neg_add_cancel`." },
  { name := "add_right_cancel", dir := "Ring",
    hint := "Because addition commutes, `rw [Ring.add_comm a c, Ring.add_comm b c] at h` reduces this directly to `add_left_cancel` (or mirror the `calc` proof with `-c` and `add_neg_cancel`)." },
  { name := "zero_mul", dir := "Ring",
    hint := "Prove `0 * a + 0 * a = 0 * a + 0` using `← Ring.right_distrib` and `Ring.add_zero`, then cancel with `add_left_cancel`." },
  { name := "mul_zero", dir := "Ring",
    hint := "Mirror of `zero_mul`: factor `a * 0 + a * 0` using `← Ring.left_distrib` and cancel additively." },
  { name := "neg_mul", dir := "Ring",
    hint := "Show `-a * b + a * b = -(a * b) + a * b` (both equal `0`), then apply `add_right_cancel`." },
  { name := "mul_neg", dir := "Ring",
    hint := "Mirror of `neg_mul`: compare `a * -b + a * b` with `-(a * b) + a * b` using `← Ring.left_distrib` and `mul_zero`." },
  { name := "neg_neg", dir := "Ring",
    hint := "Mirror of `inv_inv`: both `- -a` and `a` cancel `-a` (via a `calc` chain or `add_right_cancel`)." },
  { name := "neg_mul_neg", dir := "Ring",
    hint := "Move both minus signs outside the product with `neg_mul` and `mul_neg`, then drop the double negation." },
  { name := "mul_add_mul", dir := "Ring",
    hint := "Distribute `(a + b)` over `c + d` with `Ring.left_distrib`, then expand each term with `Ring.right_distrib`." },
  { name := "neg_zero", dir := "Ring",
    hint := "Specialize `Ring.neg_add_cancel (0 : R)` (note the `: R` annotation), then simplify with `Ring.add_zero`." },
  { name := "neg_eq_of_add_eq_zero", dir := "Ring",
    hint := "Use a `calc` chain from `-a` to `b` adding `0 = a + b` on the right (additive mirror of `eq_inv_of_mul_eq_one`)." },
  { name := "neg_add", dir := "Ring",
    hint := "Additive mirror of `mul_inv_rev`: show `(a + b) + (-b + -a) = 0`, then apply `neg_eq_of_add_eq_zero`." },
  { name := "sub_self", dir := "Ring",
    hint := "Unfold `-` with `sub_eq`, then apply `add_neg_cancel`." },
  { name := "sub_zero", dir := "Ring",
    hint := "Unfold with `sub_eq`, then simplify `-0` with `neg_zero`." },
  { name := "mul_sub", dir := "Ring",
    hint := "Unfold `-` with `sub_eq`, distribute left multiplication, and apply `mul_neg`." },
  { name := "sub_mul", dir := "Ring",
    hint := "Mirror of `mul_sub`: unfold with `sub_eq`, apply `Ring.right_distrib`, and pull the sign out with `neg_mul`." },
  -- CommRing
  { name := "mul_rotate", dir := "CommRing",
    hint := "Group `b * c` with `mul_assoc`, then apply `CommRing.mul_comm`." },
  { name := "sq_expand", dir := "CommRing",
    hint := "Expand with `mul_add_mul`, then commute `b * a` to `a * b`." },
  -- Field
  { name := "mul_inv_cancel", dir := "Field",
    hint := "Pass `a` and `ha` directly to `Field.mul_inv_cancel`." },
  { name := "inv_mul_cancel", dir := "Field",
    hint := "Commute the product with `CommRing.mul_comm`, then use `mul_inv_cancel`." },
  { name := "field_inv_one", dir := "Field",
    hint := "First prove `h1 : (1 : F) ≠ 0` from `Field.zero_ne_one` (`fun h => Field.zero_ne_one h.symm`), then apply `Field.mul_inv_cancel (1 : F) h1` and `one_mul`." },
  { name := "inv_ne_zero", dir := "Field",
    hint := "Assume `h : a⁻¹ = 0`, rewrite `Field.mul_inv_cancel a ha` using `h` and `mul_zero` to get `0 = 1`, contradicting `Field.zero_ne_one`." },
  { name := "mul_ne_zero", dir := "Field",
    hint := "Assume `hab : a * b = 0`; use `a⁻¹` (via `inv_mul_cancel a ha`) to prove `b = 0`, contradicting `hb`." },
  { name := "mul_eq_zero", dir := "Field",
    hint := "Use `cases Classical.em (a = 0) with | inl ha => ... | inr ha => ...` (or `by_cases ha : a = 0`). Split on `b = 0` to apply `mul_ne_zero`, or cancel `a` directly with `inv_mul_cancel a ha`." },
  { name := "mul_self_eq_zero", dir := "Field",
    hint := "Case-split on `mul_eq_zero a a h`; both branches yield `a = 0`." },
  { name := "field_mul_left_cancel", dir := "Field",
    hint := "Like `mul_left_cancel` in `Group`, using `inv_mul_cancel a ha` instead of `Group.inv_mul_cancel`." },
]

private def algebraWelcome : String :=
  "Welcome to Abstract Algebra!\n\n" ++
  "Following Bourbaki, you'll climb the algebraic hierarchy one axiom at a time:\n" ++
  "magma, semigroup, monoid, group, commutative group, then rings and fields,\n" ++
  "proving the basic theory of each from its axioms alone.\n\n" ++
  "Everything is built from scratch in core Lean (no Mathlib): the structures live\n" ++
  "in `AlgebraLib`, and each exercise asks you to prove a theorem that holds in\n" ++
  "*every* structure of that kind. Replace the `sorry` with a proof.\n\n" ++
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
  "proving from the axioms: cancellation, uniqueness and laws of inverses,\n" ++
  "homomorphism properties, the sign rules of rings, and that a field has no zero\n" ++
  "divisors.\n"

/-- Abstract algebra a la Bourbaki: a from-scratch climb up the algebraic
hierarchy, magmas through fields, proving each level from its axioms. -/
def algebra : Course :=
  mkCourse "algebra" "Abstract Algebra"
    "Climb the Bourbaki hierarchy, magma to field, proving each level from its axioms."
    algebraExercises (welcome := algebraWelcome) (final := algebraFinal)

private def analysisExercises : Array Exercise := #[
  -- Setoid
  { name := "r_refl", dir := "Setoid",
    hint := "Unfold `PreRat.r`: the goal is an equation whose two sides are the same expression." },
  { name := "r_symm", dir := "Setoid",
    hint := "Unfold `PreRat.r` in `h` and in the goal. The goal is `h` read from right to left." },
  { name := "r_trans", dir := "Setoid",
    hint := "`apply Int.eq_of_mul_eq_mul_right (a := b.den)` (in core Lean the cancelled factor is named `a`) trades the goal for its multiple by `b.den`; you owe `b.den ≠ 0`, which follows from `b.den_pos`.\nThen a `calc` chain, reordering factors with `Int.mul_right_comm` so that `hab` and then `hbc` can be rewritten in (or `grind` after unfolding `PreRat.r at *`)." },
  -- WellDef
  { name := "add_resp", dir := "WellDef",
    hint := "`simp only [PreRat.r, PreRat.add] at *` exposes the integer equation in the goal and in both hypotheses. The goal follows from the hypotheses by ring arithmetic (`grind`)." },
  { name := "mul_resp", dir := "WellDef",
    hint := "Same shape as `add_resp`, unfolding `PreRat.mul`." },
  { name := "neg_resp", dir := "WellDef",
    hint := "Same shape as `add_resp`, unfolding `PreRat.neg`." },
  { name := "lt_imp", dir := "WellDef",
    hint := "First unfold `PreRat.r` in `hac` and `hbd` (e.g. `unfold PreRat.r at hac hbd`) and `PreRat.ltAux at *` so `grind` can see the cross-multiplication equations. Scale `h` by the positive product `c.den * d.den`. Two `grind`-proved equations rewrite each side of the scaled inequality into the corresponding side of the goal times `a.den * b.den`; cancel that positive factor with `Int.mul_lt_mul_right`." },
  { name := "le_imp", dir := "WellDef",
    hint := "Mirror `lt_imp`: unfold `PreRat.r` and `PreRat.leAux`, scale with `Int.mul_le_mul_of_nonneg_right`, rewrite with two `grind` equations, and cancel with `Int.mul_le_mul_right`." },
  -- Rat
  { name := "add_comm", dir := "Rat",
    hint := "`induction x using MyRat.ind with | _ a b hb =>`, and likewise for `y` with fresh names. Then `add_mk` computes both sums and `mk_eq` gives the integer equation." },
  { name := "add_assoc", dir := "Rat",
    hint := "Three representatives via `MyRat.ind`, then `add_mk` until both sides are single fractions. Count the sums: four rewrites." },
  { name := "zero_add", dir := "Rat",
    hint := "Choose a representative for `x` with `MyRat.ind`. `zero_def` exposes `0` as `mk 0 1 _`; then `add_mk`, `mk_eq`, and `grind`." },
  { name := "add_zero", dir := "Rat",
    hint := "Commute the sum with `MyRat.add_comm`, then use `MyRat.zero_add`." },
  { name := "neg_add_cancel", dir := "Rat",
    hint := "Choose a representative with `MyRat.ind`. `neg_mk` computes the negation, `add_mk` computes the sum, `zero_def` exposes `0`, and `mk_eq` exposes the integer equation for `grind`." },
  { name := "neg_neg", dir := "Rat",
    hint := "Choose a representative with `MyRat.ind`. Rewrite `neg_mk` twice, then `mk_eq`, and close with `grind` (note: `omega` does not close `- -a * b = a * b`)." },
  { name := "mul_comm", dir := "Rat",
    hint := "As `add_comm`, with `mul_mk`." },
  { name := "mul_assoc", dir := "Rat",
    hint := "As `add_assoc`, with `mul_mk`." },
  { name := "one_mul", dir := "Rat",
    hint := "Choose a representative with `MyRat.ind`. `one_def` exposes `1`; then `mul_mk`, `mk_eq`, and `grind`." },
  { name := "mul_one", dir := "Rat",
    hint := "Commute the product with `MyRat.mul_comm`, then use `MyRat.one_mul`." },
  { name := "mul_zero", dir := "Rat",
    hint := "Choose a representative with `MyRat.ind`, then `zero_def`, `mul_mk`, `mk_eq`, and `grind`." },
  { name := "left_distrib", dir := "Rat",
    hint := "Choose three representatives with `MyRat.ind`. Compute the inner sum with `add_mk` before the outer product `mul_mk`; on the right, compute the two products before their sum, then `mk_eq` and `grind`." },
  { name := "right_distrib", dir := "Rat",
    hint := "Commute the outer product and expand with `MyRat.left_distrib`. Then commute each remaining product with explicit arguments, such as `MyRat.mul_comm z x`." },
  { name := "mul_inv_cancel", dir := "Rat",
    hint := "After choosing a representative `mk a b hb` via `MyRat.ind`, get `ha : a ≠ 0` from `hx`: if `a = 0` then `mk a b hb = 0` by `zero_def` and `mk_eq`. Then `inv_mk_of_ne hb ha`, `mul_mk`, `one_def`, `mk_eq`; the integer goal needs `Int.sign_mul_natAbs a` as a hypothesis for `grind`." },
  -- RatOrder
  { name := "lt_irrefl", dir := "RatOrder",
    hint := "Choose a representative `mk a b hb` with `MyRat.ind`; after `lt_mk`, the goal is `¬ a * b < a * b`." },
  { name := "lt_trans", dir := "RatOrder",
    hint := "Choose representatives `mk a b hb`, `mk c d hd`, `mk e f hf` via `MyRat.ind` and rewrite `lt_mk` at hypotheses and goal. Scale `hxy` by `f` and `hyz` by `b`, reorder products with `grind` so the middle terms match, chain with `Int.lt_trans`, and cancel `d` with `Int.mul_lt_mul_right`." },
  { name := "lt_trichotomy", dir := "RatOrder",
    hint := "Choose representatives for `x` and `y` via `MyRat.ind`. `simp only [lt_mk, mk_eq]` leaves a disjunction over `Int` comparing the same two products." },
  { name := "le_refl", dir := "RatOrder",
    hint := "Choose a representative via `MyRat.ind`. After `le_mk`, the integer goal is reflexive." },
  { name := "le_trans", dir := "RatOrder",
    hint := "As `lt_trans`, with `Int.mul_le_mul_of_nonneg_right`, `Int.le_trans`, and `Int.mul_le_mul_right`." },
  { name := "add_lt_add_left", dir := "RatOrder",
    hint := "For representatives `x = mk a b hb`, `y = mk c d hd`, `z = mk e f hf`, rewrite with `add_mk` and `lt_mk`. Scale `h` by `b * b` (`Int.mul_pos hb hb`). Prove two `grind` equations that rewrite each side of the goal as a shared term plus the corresponding side of the scaled `h`; then `omega`." },
  { name := "add_le_add_left", dir := "RatOrder",
    hint := "As `add_lt_add_left`, with `Int.mul_le_mul_of_nonneg_right`." },
  { name := "mul_pos", dir := "RatOrder",
    hint := "Choose representatives `mk a b hb` and `mk c d hd` via `MyRat.ind`. `0 < mk a b hb` unfolds through `zero_def` and `lt_mk` to `0 * b < a * 1`, so `0 < a` (likewise `0 < c`). `Int.mul_pos` gives `0 < a * c`." },
  { name := "abs_nonneg", dir := "RatOrder",
    hint := "Choose a representative via `MyRat.ind`, then `abs_mk`, `zero_def`, `le_mk`; `omega` knows a cast `natAbs` is nonnegative." },
  { name := "abs_neg", dir := "RatOrder",
    hint := "Choose a representative via `MyRat.ind`, then `neg_mk`, `abs_mk`, `mk_eq`, and `Int.natAbs_neg`." },
  { name := "abs_mul", dir := "RatOrder",
    hint := "Choose representatives via `MyRat.ind`. After `mul_mk`, `abs_mk`, `mul_mk`, and `mk_eq`, rewrite with `Int.natAbs_mul`, then `push_cast` distributes the cast over the product." },
  { name := "abs_add_le", dir := "RatOrder",
    hint := "For representatives `x = mk a b hb` and `y = mk c d hd`, reduce to `((a * d + c * b).natAbs : Int) ≤ (a.natAbs : Int) * d + (c.natAbs : Int) * b` and scale it by `b * d` with `Int.mul_le_mul_of_nonneg_right`.\nFor the reduction: start from `Int.natAbs_add_le (a * d) (c * b)`, rewrite with `Int.natAbs_mul`, transport with `exact_mod_cast`, `push_cast`, and replace `(b.natAbs : Int)` by `b` and `(d.natAbs : Int)` by `d` (`omega` proves both)." },
  { name := "abs_lt", dir := "RatOrder",
    hint := "Choose representatives `x = mk a b hb` and `y = mk c d hd` via `MyRat.ind`. After `simp only [abs_mk, neg_mk, lt_mk, Int.neg_mul]`, `by_cases h : 0 ≤ a`. In each branch, rewrite `(a.natAbs : Int) * d` as `a * d` or `-(a * d)`, record the sign of `a * d` (`Int.mul_nonneg` or `Int.mul_neg_of_neg_of_pos`), and `omega` decides the iff." },
  { name := "archimedean", dir := "RatOrder",
    hint := "For representative `mk a b hb`, witness `a.natAbs + 1`. After `ofInt_def`, `lt_mk`, and `push_cast`, get `(↑a.natAbs + 1) * 1 ≤ (↑a.natAbs + 1) * b` from `Int.mul_le_mul_of_nonneg_left` and let `omega` assemble the chain." },
  { name := "exists_between", dir := "RatOrder",
    hint := "For representatives `x = mk a b hb` and `y = mk c d hd`, take the midpoint `mk (a * d + c * b) (2 * (b * d)) _`. Each inequality is the hypothesis `a * d < c * b` scaled by `b` (respectively `d`), rearranged by `grind`-proved equations and finished by `omega` (or closed directly with `grind`)." },
  -- Cauchy
  { name := "const_isCauchy", dir := "Cauchy",
    hint := "Any threshold works: `refine ⟨0, fun m n _ _ => ?_⟩`. First unfold `constSeq` with `simp only [constSeq]`, then rewrite with `MyRat.sub_self` and `MyRat.abs_zero`." },
  { name := "add_isCauchy", dir := "Cauchy",
    hint := "`exists_half hε` gives `δ` with `δ + δ = ε`. Take thresholds for `f` and `g` at `δ` and use their `Nat.max`. Regroup the difference with `MyRat.add_sub_add`, then `abs_add_le` and `MyRat.add_lt_add` in a `calc`." },
  { name := "neg_isCauchy", dir := "Cauchy",
    hint := "Same threshold as `hf`. `MyRat.neg_sub_neg` turns `(-f m) - (-f n)` into `f n - f m`, and `abs_sub_comm` swaps it back." },
  { name := "equiv_refl", dir := "Cauchy",
    hint := "Any threshold works: `refine ⟨0, fun n _ => ?_⟩`. Rewrite `f n - f n` with `MyRat.sub_self` and `MyRat.abs_zero`." },
  { name := "equiv_symm", dir := "Cauchy",
    hint := "Reuse the threshold from `h`; `MyRat.abs_sub_comm`." },
  { name := "equiv_trans", dir := "Cauchy",
    hint := "Split `ε`, take the `Nat.max` of the two thresholds, and chain `MyRat.abs_sub_le (f n) (g n) (h n)` with `MyRat.add_lt_add`." },
  -- Real
  { name := "add_comm", dir := "Real",
    hint := "`induction x using MyReal.ind with | _ f hf =>` and likewise for `y`; `add_mk` on both sides; then `eq_of_equiv` and `equiv_of_eq` with `MyRat.add_comm` at each index." },
  { name := "add_assoc", dir := "Real",
    hint := "Three representatives via `MyReal.ind`, four `add_mk`s, pointwise `MyRat.add_assoc`." },
  { name := "zero_add", dir := "Real",
    hint := "Choose a representative via `MyReal.ind`. `zero_def` exposes `0` as a constant sequence; `add_mk`; pointwise `MyRat.zero_add`." },
  { name := "add_zero", dir := "Real",
    hint := "`MyReal.add_comm`, then `MyReal.zero_add`." },
  { name := "neg_add_cancel", dir := "Real",
    hint := "Choose a representative via `MyReal.ind`, then `neg_mk`, `add_mk`, `zero_def`; pointwise `MyRat.neg_add_cancel`." },
  { name := "mul_comm", dir := "Real",
    hint := "As `add_comm`, with `mul_mk` and `MyRat.mul_comm`." },
  { name := "mul_assoc", dir := "Real",
    hint := "As `add_assoc`, with `mul_mk` and `MyRat.mul_assoc`." },
  { name := "one_mul", dir := "Real",
    hint := "Choose a representative via `MyReal.ind`. `one_def`, `mul_mk`; pointwise `MyRat.one_mul`." },
  { name := "mul_one", dir := "Real",
    hint := "`MyReal.mul_comm`, then `MyReal.one_mul`." },
  { name := "left_distrib", dir := "Real",
    hint := "Choose three representatives via `MyReal.ind`, then `add_mk`, three `mul_mk`s, `add_mk`; pointwise `MyRat.left_distrib`." },
  { name := "ofRat_add", dir := "Real",
    hint := "`ofRat_def` three times, then `add_mk`; the two sequences agree at every index by `rfl`." },
  { name := "ofRat_mul", dir := "Real",
    hint := "As `ofRat_add`, with `mul_mk`." },
  -- Capstone
  { name := "ofRat_pos", dir := "Capstone",
    hint := "`rw [lt_def, sub_zero, ofRat_def, isPos_mk]`. The eventual lower bound for the constant sequence at `q` is `q` itself, from index `0`." },
  { name := "cauchy_seq_converges", dir := "Capstone",
    hint := "Split `ε = δ + δ` with `MyRat.exists_half` and take `N` from `hf` at `δ`. For `k ≥ N`, unfold `<` and beta-reduce using `show IsPos (ofRat ε - |ofRat (f k) - mk f hf|)` (or `rw [lt_def]; dsimp only`). Compute the representative with `rw [ofRat_def, ofRat_def, sub_mk, abs_mk, sub_mk, isPos_mk]` (`ofRat_def` twice!), then offer margin `δ` with threshold `N`.\nRun `simp only [constSeq]`, fold `a + -b` into `a - b` with `rw [← MyRat.sub_eq]` (twice to also fold inside `|...|`), and finish using `MyRat.le_of_lt (hN k n hk hn)`, `MyRat.le_sub_iff`, `← hδδ`, and `MyRat.add_le_add_left`." },
  -- Metric
  { name := "tendsto_const", dir := "Metric",
    hint := "Any threshold. `dist_self` makes the distance `0`, and `MyReal.ofRat_pos hε` is the bound." },
  { name := "converges_isCauchySeq", dir := "Metric",
    hint := "Split `ε` with `MyRat.exists_half` and take the threshold from `h` at the half. `dist_triangle` through `L`, `dist_comm` to orient the second distance, `MyReal.add_lt_add`, and `← MyReal.ofRat_add` to recombine." },
  -- RealField
  { name := "mul_inv_cancel", dir := "RealField",
    hint := "After choosing a representative via `MyReal.ind`, `hnn : ¬ CauSeq.Null ⟨f, hf⟩` follows from `hx` and `mk_eq_zero_iff.mpr`, and `CauSeq.apart hnn` gives `q` and `N`. Rewrite with `inv_mk_of_not_null hnn`, `mul_mk`, `one_def`; `apply eq_of_equiv` and use threshold `N`.\nReduce the unreduced lambda with `dsimp only` (or `show |f n * (f n)⁻¹ - constSeq 1 n| < ε`) and `simp only [constSeq]` before rewriting. Past `N`, `f n ≠ 0` (`MyRat.ne_zero_of_pos_abs`), so `MyRat.mul_inv_cancel`, `MyRat.sub_self`, and `MyRat.abs_zero` reduce the difference to `0`." },
  -- Complete
  { name := "approx", dir := "Complete",
    hint := "For representative `x = mk f hf` via `MyReal.ind`, `cauchy_seq_converges f hf ε hε` gives a threshold `N`; take `q := f N` (using `Nat.le_refl N`) and flip the difference with `MyReal.abs_sub_comm`." },
  { name := "approx_isCauchy", dir := "Complete",
    hint := "Give a quarter of `ε` to each approximation error and half to `|x m - x n|` (two uses of `MyRat.exists_half`). Thresholds: `tolSeq_lt` for the quarter, `hx` for the half (`dist` on `MyReal` is definitionally `|a - b|`); use their `Nat.max`.\nMove the goal into ℝ with `← ofRat_lt_iff`, `ofRat_abs`, `ofRat_sub`, then chain `abs_sub_le` through `x m` and `x n`." },
  { name := "tendsto_of_approx", dir := "Complete",
    hint := "Half of `ε` for each piece (`MyRat.exists_half`). Thresholds: `tolSeq_lt` for the approximation error, `hq` for the limit. On `MyReal`, `dist (x k) L` is definitionally `|x k - L|` (`show |x k - L| < ofRat ε`). Chain `abs_sub_le` through `ofRat (q k)`; bound the first piece by `hqspec k` and `ofRat_lt`, the second by the bound from `hq`." },
  { name := "complete", dir := "Complete",
    hint := "Build `q` and `hqspec` with `Classical.choose` and `Classical.choose_spec` on `approx (x k) (tolSeq_pos k)`, as in the unit notes. Then `approx_isCauchy hx hqspec` shows `q` is Cauchy, the limit is `mk q _`, and `tendsto_of_approx` with `cauchy_seq_converges q _` finishes." }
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
  "the lemmas it needs; each exercise states the theorem and at most a sentence of\n" ++
  "strategy. Choosing the tools is the exercise. Use `#check` to read a lemma and\n" ++
  "`exact?` to search; `lake exe leanlings hint` gives a next step when you are stuck.\n" ++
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
    "Construct ℚ, then ℝ via Cauchy sequences (no Mathlib), and prove their theory."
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
