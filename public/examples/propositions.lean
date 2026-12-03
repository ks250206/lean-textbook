import Std

-- 命題と証明

namespace LeanBook

example (P Q : Prop) (h : P ∧ Q) : Q ∧ P := by
  constructor
  · exact h.2
  · exact h.1

example (P : Prop) : P → P := by
  intro h
  exact h

#eval decide ((7 : Nat) ≤ 9)
example : (7 : Nat) ≤ 9 := by decide
example (n : Nat) : n ≤ n + 2 := by omega

end LeanBook
