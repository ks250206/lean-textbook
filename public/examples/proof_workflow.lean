import Std

-- ゴールから証明を組み立てる

namespace LeanBook

example (P Q : Prop) : P ∨ Q → Q ∨ P := by
  intro h
  cases h with
  | inl hp => exact Or.inr hp
  | inr hq => exact Or.inl hq

example : ∃ n : Nat, n + 1 = 3 := by
  exact ⟨2, rfl⟩

example (P Q R : Prop) (hp : P) (first : P → Q) (step : Q → R) : R := by
  apply step
  have hq : Q := first hp
  exact hq

example (P Q R : Prop) (hp : P) (first : P → Q) (step : Q → R) : R :=
  step (first hp)

example (a b c : Nat) (hab : a = b) (hbc : b = c) : a + 1 = c + 1 := by
  calc
    a + 1 = b + 1 := congrArg (fun x : Nat => x + 1) hab
    _ = c + 1 := congrArg (fun x : Nat => x + 1) hbc

end LeanBook
