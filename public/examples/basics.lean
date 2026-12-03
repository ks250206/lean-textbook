import Std

-- 型・値・関数

namespace LeanBook

#eval (3 - 5 : Nat) -- 0
#eval (3 - 5 : Int) -- -2
#check true
#check ("Lean", 4)

def addOffset (base offset : Int) : Int := base + offset
def corrected : Int → Int := fun reading => addOffset reading (-2)
#eval corrected 10 -- 8
#check addOffset 10 -- Int → Int

def twice (f : Nat → Nat) (x : Nat) : Nat := f (f x)
#eval twice (fun n => n + 3) 1 -- 7

end LeanBook
