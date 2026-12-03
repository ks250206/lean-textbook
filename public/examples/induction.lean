import Std

-- 場合分けと帰納法

namespace LeanBook

example (x : Option Nat) : x = none ∨ ∃ n, x = some n := by
  cases x with
  | none => exact Or.inl rfl
  | some n => exact Or.inr ⟨n, rfl⟩

def sizes : List Nat → Nat
  | [] => 0
  | _ :: xs => 1 + sizes xs

theorem sizes_eq_length (xs : List Nat) : sizes xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp [sizes, ih, Nat.add_comm]

end LeanBook
