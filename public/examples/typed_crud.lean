import Std

-- 型で不正な入力を防ぐCRUD

namespace LeanBook

structure Task where
  id : Nat
  title : String
  titleNonempty : title ≠ ""

inductive TaskError where
  | blankTitle
  | missingId (id : Nat)
  | duplicateId (id : Nat)
  deriving Repr

def Task.fromInput (id : Nat) (title : String) : Except TaskError Task :=
  if h : title ≠ "" then
    .ok ⟨id, title, h⟩
  else
    .error .blankTitle

example (t : Task) : t.title ≠ "" :=
  t.titleNonempty

abbrev Store := List Task

def readTask (db : Store) (id : Nat) : Option Task :=
  db.find? (fun t => t.id == id)

def createTask (db : Store) (id : Nat) (title : String) : Except TaskError Store := do
  if (readTask db id).isSome then
    throw (.duplicateId id)
  let t ← Task.fromInput id title
  pure (t :: db)

def updateTask (db : Store) (id : Nat) (title : String) : Except TaskError Store := do
  if (readTask db id).isNone then
    throw (.missingId id)
  let replacement ← Task.fromInput id title
  pure (db.map fun t => if t.id == id then replacement else t)

def deleteTask (db : Store) (id : Nat) : Except TaskError Store :=
  if (readTask db id).isNone then
    .error (.missingId id)
  else
    .ok (db.filter fun t => t.id != id)

def renameDemo : Except TaskError (Option String) := do
  let db ← createTask [] 7 "測定データを整理"
  let db ← updateTask db 7 "図を確認"
  pure ((readTask db 7).map Task.title)

def deleteDemo : Except TaskError Bool := do
  let db ← createTask [] 7 "図を確認"
  let db ← deleteTask db 7
  pure ((readTask db 7).isNone)

def blankIsRejected : Bool :=
  match Task.fromInput 7 "" with
  | .error .blankTitle => true
  | _ => false

#eval renameDemo         -- Except.ok (some "図を確認")
#eval deleteDemo         -- Except.ok true
#eval blankIsRejected    -- true

example : blankIsRejected = true := by decide

end LeanBook
