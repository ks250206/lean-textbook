import Std

-- ループと let mut

namespace LeanBook

def sumBefore (limit : Nat) (xs : List Nat) : Nat := Id.run do
  let mut total := 0
  for x in xs do
    if x ≥ limit then
      break
    total := total + x
  return total

#eval sumBefore 4 [2, 3, 4, 5] -- 5

def sumFold (xs : List Nat) : Nat :=
  xs.foldl (· + ·) 0

def printResult : IO Unit := do
  IO.println (sumFold [2, 3, 4])

#eval printResult

end LeanBook
