import Std

-- Leanのエラーを読む

namespace LeanBook

example (P Q : Prop) (hp : P) (bridge : P → Q) : Q := by
  fail_if_success exact hp
  exact bridge hp

#check List.map
#check (List.map (fun x : Nat => x + 1))
#check (List.map (fun x : Nat => x + 1) [1, 2, 3])

def emptyCounts : List Nat := []
def missingCount : Option Nat := none

end LeanBook
