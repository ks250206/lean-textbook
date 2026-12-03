import Std

-- リスト・配列・再帰

namespace LeanBook

#eval [1, 2, 3].map (fun x : Nat => x * 10)
#eval ([1, 4, 7] : List Nat).filter (fun x => decide (4 ≤ x))
#eval ([1, 2, 3] : List Nat).foldl (fun acc x => acc + x) 0

def energies : Array Nat := #[3, 7, 9]
#eval energies[1]? -- some 7
#eval energies[10]? -- none

def countPositive : List Int → Nat
  | [] => 0
  | x :: xs => (if 0 < x then 1 else 0) + countPositive xs

#eval countPositive [-1, 0, 2, 4]

end LeanBook
