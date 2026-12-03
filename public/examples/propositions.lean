import Std

-- 命題と証明

namespace LeanBook

example (P : Prop) (h : P) : P := by
  exact h

example (P : Prop) (h : P) : P := h

example (P : Prop) : P → P :=
  fun h => h

example (P Q : Prop) (h : P ∧ Q) : P :=
  h.left

example (P Q : Prop) (h : P ∧ Q) : Q :=
  h.right

example (P Q : Prop) (h : P ∧ Q) : Q ∧ P := by
  constructor
  · exact h.right
  · exact h.left

example (P Q : Prop) (h : P ↔ Q) (hp : P) : Q :=
  h.mp hp

#eval decide ((7 : Nat) ≤ 9)
example : (7 : Nat) ≤ 9 := by decide
example (n : Nat) : n ≤ n + 2 := by omega

end LeanBook
