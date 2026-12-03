import Std

-- 仕様と実装を分ける

namespace LeanBook

def readFirst (xs : List Int) : Option Int :=
  match xs with
  | [] => none
  | x :: _ => some x

theorem readFirst_empty : readFirst [] = none := rfl

theorem readFirst_cons (x : Int) (xs : List Int) :
    readFirst (x :: xs) = some x := rfl

def sumTail (acc : Nat) : List Nat → Nat
  | [] => acc
  | x :: xs => sumTail (acc + x) xs

def sumSpec : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumSpec xs

theorem sumTail_eq (xs : List Nat) (acc : Nat) :
    sumTail acc xs = acc + sumSpec xs := by
  induction xs generalizing acc with
  | nil => simp [sumTail, sumSpec]
  | cons x xs ih =>
    simp [sumTail, sumSpec, ih, Nat.add_assoc]

end LeanBook
