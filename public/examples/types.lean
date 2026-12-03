import Std

-- ジェネリクス・型クラス・依存型

namespace LeanBook

def keepFirst {α β : Type} (a : α) (_ : β) : α := a
#check keepFirst 7 "sample"

def explain {α : Type} [ToString α] (x : α) : String :=
  "value = " ++ toString x
#eval explain (12 : Nat)

def channelLabel : Fin 3 → String
  | ⟨0, _⟩ => "survey"
  | ⟨1, _⟩ => "fine"
  | ⟨2, _⟩ => "reference"

#eval channelLabel ⟨2, by decide⟩

def validCode (n : Nat) : Prop := n < 100
def code7 : { n : Nat // validCode n } :=
  ⟨7, by unfold validCode; decide⟩
#eval code7.val

end LeanBook
