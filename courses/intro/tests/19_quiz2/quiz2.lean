-- Hidden correctness checks for this exercise (not shown to the learner).
deriving instance BEq for Except

-- Part 1: safeDivTwice
#guard safeDivTwice 100 5 4 == some 5
#guard safeDivTwice 100 0 4 == none
#guard safeDivTwice 100 5 0 == none
#guard safeDivTwice 100 0 0 == none
#guard safeDivTwice 25 2 3 == some 4

-- Part 2: sumOfSquares
#guard sumOfSquares 0 == 0
#guard sumOfSquares 1 == 1
#guard sumOfSquares 3 == 14
#guard sumOfSquares 4 == 30

-- Part 3: countOccurrences
#guard countOccurrences 3 [1, 3, 2, 3, 3] == 3
#guard countOccurrences "a" ["b", "a", "c"] == 1
#guard countOccurrences 7 ([] : List Nat) == 0
#guard countOccurrences 9 [1, 2, 3] == 0

-- Part 4: checkBounds
#guard checkBounds 0 100 50 == .ok 50
#guard checkBounds 0 100 0 == .ok 0
#guard checkBounds 0 100 100 == .ok 100
#guard checkBounds 10 20 9 == .error "too small"
#guard checkBounds 10 20 21 == .error "too large"
#guard checkBounds 10 5 7 == .error "too small"

-- Part 5: squaresAbove
#guard squaresAbove 2 #[1, 2, 3, 4] == #[9, 16]
#guard squaresAbove 2 #[1, 2, 3, 4, 2, 5] == #[9, 16, 25]
#guard squaresAbove 10 #[1, 5, 10] == #[]
#guard squaresAbove 0 #[] == #[]

-- Part 6: PairUtils and swapAndBump
#guard PairUtils.mapFst (· * 10) (3, "a") == (30, "a")
#guard PairUtils.mapFst String.length ("lean", true) == (4, true)
#guard PairUtils.swapPair (1, "x") == ("x", 1)
#guard PairUtils.swapPair (true, 42) == (42, true)
#guard swapAndBump ("hi", 4) == (5, "hi")
#guard swapAndBump ("zero", 0) == (1, "zero")
