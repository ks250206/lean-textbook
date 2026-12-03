import Std

-- 構文とタクティク早見表

namespace LeanBook

def isAccepted (x : Int) : Bool := decide ((0 : Int) ≤ x)

example (x : Int) : isAccepted x = true ↔ 0 ≤ x := by
  simp [isAccepted]

end LeanBook
