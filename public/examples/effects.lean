import Std

-- Option・Except・IO と do

namespace LeanBook

def sumFields (left right : String) : Option Nat := do
  let a ← left.toNat?
  let b ← right.toNat?
  pure (a + b)

#eval sumFields "17" "3"  -- some 20
#eval sumFields "17" "X"  -- none

def parseCount (raw : String) : Except String Nat :=
  match raw.toNat? with
  | some n => .ok n
  | none => .error s!"個数が自然数ではありません: {raw}"

def sumCounts (left right : String) : Except String Nat := do
  let a ← parseCount left
  let b ← parseCount right
  pure (a + b)

#eval sumCounts "17" "X"

def showCount (raw : String) : IO Unit :=
  match raw.toNat? with
  | some n => IO.println s!"件数: {n}"
  | none => IO.println "件数を読めませんでした"

#eval showCount "12"

end LeanBook
