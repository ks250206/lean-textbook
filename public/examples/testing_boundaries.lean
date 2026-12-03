import Std

-- テスト・型・証明を使い分ける

namespace LeanBook

inductive Acquisition where
  | measured (value : Int)
  | failed
  deriving Repr

inductive Decision where
  | accept (value : Int)
  | unused (value : Int)
  | failed
  deriving Repr, DecidableEq

def classify (lo : Int) : Acquisition → Decision
  | .failed => .failed
  | .measured x => if lo ≤ x then .accept x else .unused x

#eval ([.measured 8, .failed, .measured 4] : List Acquisition).map (classify 5)
-- [Decision.accept 8, Decision.failed, Decision.unused 4]

theorem accepted_meets_threshold {lo x y : Int}
    (h : classify lo (.measured x) = .accept y) : lo ≤ y := by
  by_cases ok : lo ≤ x
  · simp [classify, ok] at h
    rw [← h]
    exact ok
  · simp [classify, ok] at h

theorem failed_is_distinct (lo : Int) :
    classify lo .failed = .failed := rfl

example : classify 5 (.measured 5) = .accept 5 := by decide

end LeanBook
