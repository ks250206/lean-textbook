import Std

-- 実例：測定値フィルタを検証する

namespace LeanBook

def atLeast (lo : Int) (xs : List Int) : List Int :=
  xs.filter (fun x => decide (lo ≤ x))

#eval atLeast 5 [8, 3, 5, 8, -1] -- [8, 5, 8]
#eval atLeast 5 [] -- []

theorem mem_atLeast (lo y : Int) (xs : List Int) :
    y ∈ atLeast lo xs ↔ y ∈ xs ∧ lo ≤ y := by
  simp [atLeast]

end LeanBook
