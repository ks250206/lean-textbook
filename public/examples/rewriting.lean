import Std

-- 書き換えと simp

namespace LeanBook

def bump (n : Nat) := n + 1
example (n : Nat) : bump n = n + 1 := rfl

example (a b : Nat) (h : a = b) : a + 2 = b + 2 := by
  rw [h]

example (xs : List Nat) : xs ++ [] = xs := by
  simp

example (a b : Nat) : a + b + 1 = b + a + 1 := by
  calc
    a + b + 1 = (a + b) + 1 := rfl
    _ = (b + a) + 1 := by rw [Nat.add_comm a b]

example (n : Nat) (h : 2 ≤ n) : 1 < n := by
  omega

end LeanBook
