-- Hidden correctness checks for this exercise (not shown to the learner).
#guard divideThenDivide 100 5 4 == some 5
#guard divideThenDivide 25 2 3 == some 4
#guard divideThenDivide 0 5 4 == some 0
#guard divideThenDivide 100 0 4 == none
#guard divideThenDivide 100 5 0 == none
#guard divideThenDivide 100 0 0 == none
#guard safeSumDiv 10 2 9 3 == some 8
#guard safeSumDiv 7 2 5 2 == some 5
#guard safeSumDiv 0 4 0 5 == some 0
#guard safeSumDiv 10 0 9 3 == none
#guard safeSumDiv 10 2 9 0 == none
#guard safeSumDiv 10 0 9 0 == none
