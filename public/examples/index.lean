import Std

-- Lean 4 実践リファレンス

namespace LeanBook

def increment (n : Nat) : Nat := n + 1

#eval increment 41
example (n : Nat) : increment n > n := by
  unfold increment
  omega

end LeanBook
