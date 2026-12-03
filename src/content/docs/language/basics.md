---
title: "型・値・関数"
description: "Nat、Int、Bool、型注釈、関数の部分適用。"
sidebar:
  order: 1
---
## 値は型を持つ

`Nat` は自然数、`Int` は負数を含む整数です。式が見た目どおりでも、算術の意味が型で変わります。たとえば自然数の引き算は 0 より小さくなりません。

```lean
#eval (3 - 5 : Nat) -- 0
#eval (3 - 5 : Int) -- -2
#check true
#check ("Lean", 4)
```

## 関数を定義し、途中まで適用する

`Nat → Nat → Nat` は `Nat → (Nat → Nat)` と読めます。引数を一つ渡した結果も関数です。カンマで並べるのではなく、空白で引数を渡します。

```lean
def addOffset (base offset : Int) : Int := base + offset
def corrected : Int → Int := fun reading => addOffset reading (-2)
#eval corrected 10 -- 8
#check addOffset 10 -- Int → Int

def twice (f : Nat → Nat) (x : Nat) : Nat := f (f x)
#eval twice (fun n => n + 3) 1 -- 7
```

## 型を推論させるときと指定するとき

局所変数は型推論に任せ、公開する関数の引数と戻り値には型を明示すると読みやすくなります。オーバーロードされた数値や空のリストは `([] : List Nat)` のように注釈できます。

:::note[`Bool` と `Prop` は別]
`true` は計算する値、`n ≤ 10` は証明の対象です。判定できる命題を `Bool` にするなら `decide (n ≤ 10)` を使います。
:::
