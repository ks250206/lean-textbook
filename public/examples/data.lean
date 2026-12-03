import Std

-- データ型とパターンマッチ

namespace LeanBook

def firstOrNone (xs : List Int) : Option Int :=
  match xs with
  | [] => none
  | x :: _ => some x

#eval firstOrNone []
#eval firstOrNone [0, 12]

structure Reading where
  id : Nat
  milliVolt : Int
  deriving Repr

inductive Sample where
  | missing
  | saturated
  | measured (reading : Reading)
  deriving Repr

def voltage (s : Sample) : Option Int :=
  match s with
  | .missing | .saturated => none
  | .measured r => some r.milliVolt

#eval voltage (.measured { id := 1, milliVolt := -12 })

end LeanBook
