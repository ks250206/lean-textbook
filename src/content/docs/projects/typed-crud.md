---
title: "型で不正な入力を防ぐCRUD"
description: "依存型を使い、空のタイトルを持たないタスク管理の核をつくる。"
sidebar:
  order: 1
---

## 作るもの：小さなタスク帳

ID とタイトルを持つタスクを、作成・取得・更新・削除します。ここでは順番を次のように分けます。

1. **入力**は外から来た文字列。空でも受け取れます。
2. **検証**で空ならエラーを返し、そうでなければ証明を得ます。
3. **内部データ**には「タイトルが空でない」という証明を持たせます。

`structure` を C の構造体と見比べると、違いは最後のフィールドです。`titleNonempty` の型は、その**直前のフィールド `title` の値に依存**します。これが依存型の具体例です。

```lean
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
```

`if h : 条件 then ... else ...` は分岐の内側で条件の証明を使える構文です。成功側では `h : title ≠ ""` があるので `Task` を組み立てられます。単にフィールド名に `Nonempty` と書いたのではなく、その型に合う証明を実際に渡しています。証明そのものは実行時のデータとして保持されません。外部入力を判定する処理は実行されます。

:::caution[この例の「空」]
拒否するのは空文字列だけです。空白だけの入力を拒否するには、正規化した値を内部に保存し、その値を検証してください。
:::

## Create・Read・Update・Delete

まずは DB を使わず、`List Task` をデータの置き場所にします。成功・失敗の両方がわかる短いコードにして、Web のコントローラや SQL から切り離します。

```lean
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
```

## 何を型が保証し、何を保証しないか

| 性質 | この例での扱い |
| --- | --- |
| `Task` のタイトルが空でない | `Task` のフィールドの型で保証。更新しても作り直すたびに証明が必要 |
| 同じ ID を二度作成しない | `createTask` が実行時に検査。任意の `List Task` の重複なしを型で保証してはいない |
| DB 保存後も重複がない | この例の対象外。実装するなら DB の一意制約と並行処理を別に設計 |
| URL・認証・永続化 | 未実装。この章は Web アプリのドメイン層だけ |

実際に HTTP をつなぐときは「生の JSON → パース → `Task.fromInput` → 保存」とつなぎます。読み出した DB 行を信用できないなら、読み出し時にも同じ型へ変換します。API のエラーには空タイトルと存在しない ID を区別して返せます。

**次の練習：** `done : Bool` を追加し、タイトルを変えずに完了フラグだけ変える関数を作ってください。既存の `t.titleNonempty` を再利用できる理由を説明できれば、この型の設計意図をつかめています。

関連：[Option・Except・IO](../../language/effects/)・[実務で何を検証するか](../../verification/testing-boundaries/)・[Leanで作ったCRUD Webアプリのコード](https://github.com/ks250206/crud-web-app-by-lean4/blob/main/App/Domain.lean)
