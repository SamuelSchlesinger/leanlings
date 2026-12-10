/- # Quiz 1: Library Catalog

  Build a small library catalog system! This quiz combines
  concepts from the preceding units. Work through one numbered part
  at a time, checking your code as you go. Earlier lessons remain useful
  references; this is practice combining ideas, not a memory test.

  Some functions below are written as `TypeName.method` (dot notation):
  if `b : Book`, then `b.isLong` calls `Book.isLong b`. When a stub ends in
  `:= sorry`, drop `:=` to write `| pattern => ...` clauses directly.

  TODO: Complete all definitions and proofs.
-/

-- =============================================
-- Part 1: Types (Units 5, 6, 12)
-- =============================================

-- Here are the types for our catalog.

inductive Genre where
  | science
  | history
  | fantasy
  deriving Repr

inductive Rating where
  | stars (n : Nat)
  | unrated
  deriving Repr

structure Book where
  title  : String
  author : String
  pages  : Nat
  genre  : Genre
  rating : Rating := .unrated
  deriving Repr

-- 1. Implement BEq for Genre.
instance : BEq Genre where
  beq := sorry

-- 2. Implement ToString for Rating:
--    stars 1 => "1 star", unrated => "unrated",
--    and all other counts `stars n` => "<n> stars" (e.g. "0 stars", "5 stars").
instance : ToString Rating where
  toString := sorry

-- =============================================
-- Part 2: Functions (Units 2, 3, 4)
-- =============================================

-- 3. Return "science", "history", or "fantasy", all lowercase.
def Genre.name : Genre → String := sorry

-- 4. Extract the star count from a Rating (0 if unrated).
def Rating.toNat : Rating → Nat := sorry

-- 5. Is a book "long"? (more than 300 pages)
def Book.isLong (b : Book) : Bool := sorry

-- 6. Is a book worth reading? A book is worth reading
--    if it has more than 3 stars, or is a long science book.
def Book.isWorthReading (b : Book) : Bool := sorry

-- 7. Describe a book: "<title> by <author> (<pages> pages, <genre>)"
--    Use `b.genre.name` for `<genre>` (`Genre` has no `ToString` instance).
def Book.describe (b : Book) : String := sorry

-- 8. Return a copy of the book with a new rating.
def Book.withRating (b : Book) (r : Rating) : Book := sorry

-- 9. Find the first book with this exact title. Return none if not found.
def findBook (title : String) : List Book → Option Book := sorry

-- =============================================
-- Part 3: Higher-Order & Recursive (Units 3, 7)
-- =============================================

-- 10. Keep only books of a given genre.
def booksOfGenre (g : Genre) (books : List Book) : List Book := sorry

-- 11. Extract all book titles from a catalog.
def titles (books : List Book) : List String := sorry

-- 12. Compute the total page count for a catalog.
def totalPages (books : List Book) : Nat := sorry

-- 13. Render a star rating as a string of stars:
--     starBar (.stars 3) = "***", starBar (.stars 0) = "", starBar .unrated = ""
def starBar : Rating → String := sorry

-- =============================================
-- Part 4: Proofs (Units 8, 9, 10, 11)
-- =============================================

-- 14. A book with 0 pages is not long.
theorem zero_not_long (b : Book) (h : b.pages = 0) :
    b.isLong = false := by
  sorry

-- 15. withRating gives back the rating it was given.
theorem withRating_rating (b : Book) (r : Rating) :
    (b.withRating r).rating = r := by
  sorry

-- 16. An unrated book has a star count of 0.
theorem unrated_zero_stars (b : Book) (h : b.rating = .unrated) :
    b.rating.toNat = 0 := by
  sorry

-- 17. Science and history are different genres.
-- `a ≠ b` (type `\ne`) means `a = b → False`. `Genre` has no `DecidableEq`
-- instance, so `decide` will not work here; assume the equality and rule it out.
theorem science_ne_history : Genre.science ≠ Genre.history := by
  sorry

-- 18. Every genre is science, history, or fantasy.
-- Use `match g with | .science => ... | ...` (either inside `by` with `exact`
-- on each branch, or drop `by` for a term-mode `match`). Remember `∨` associates
-- to the right: `A ∨ B ∨ C` means `A ∨ (B ∨ C)`.
theorem genre_cases (g : Genre) :
    g = .science ∨ g = .history ∨ g = .fantasy := by
  sorry

-- For the induction proofs below:
def pageCount : List Book → Nat
  | [] => 0
  | b :: bs => b.pages + pageCount bs

def bookTitles : List Book → List String
  | [] => []
  | b :: bs => b.title :: bookTitles bs

-- 19. pageCount distributes over append.
theorem pageCount_append (l1 l2 : List Book) :
    pageCount (l1 ++ l2) = pageCount l1 + pageCount l2 := by
  sorry

-- 20. bookTitles distributes over append.
theorem bookTitles_append (l1 l2 : List Book) :
    bookTitles (l1 ++ l2) = bookTitles l1 ++ bookTitles l2 := by
  sorry

-- =============================================
