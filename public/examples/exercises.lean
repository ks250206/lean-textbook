import Std

-- 演習と解答

namespace LeanBook

def adjust (reading offset : Int) : Int := reading - offset
#eval adjust 5 9
example : adjust 5 9 = -4 := rfl

def first (xs : List Int) : Option Int :=
  match xs with
  | [] => none
  | x :: _ => some x
example : first [] = none := rfl
example : first [0] = some 0 := rfl

def countInitialEvens (xs : List Nat) : Nat := Id.run do
  let mut count := 0
  for x in xs do
    if x % 2 ≠ 0 then break
    count := count + 1
  return count
#eval countInitialEvens [2, 4, 7, 8]

example (P Q : Prop) : P ∧ Q → P := by
  intro h
  exact h.1

example (n : Nat) : n + 2 = 2 + n :=
  Nat.add_comm n 2

def appendZero (xs : List Nat) := xs ++ [0]
example (xs : List Nat) : (appendZero xs).length = xs.length + 1 := by
  simp [appendZero]

def items : List Nat → Nat
  | [] => 0
  | _ :: xs => items xs + 1

example (xs : List Nat) : items xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [items, ih]

def atMost (hi : Int) (xs : List Int) :=
  xs.filter (fun x => decide (x ≤ hi))

example (y hi : Int) (xs : List Int) :
    y ∈ atMost hi xs ↔ y ∈ xs ∧ y ≤ hi := by
  simp [atMost]

end LeanBook
