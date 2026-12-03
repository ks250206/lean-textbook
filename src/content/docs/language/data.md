---
title: "データ型とパターンマッチ"
description: "Option、構造体、帰納型と単位。"
sidebar:
  order: 2
---
## 欠測は 0 で表さない

`Option α` は値のない `none` と、値のある `some x` を分けます。実験値のゼロは有効な測定値になり得るので、欠測の代用にはしません。

```lean
def firstOrNone (xs : List Int) : Option Int :=
  match xs with
  | [] => none
  | x :: _ => some x

#eval firstOrNone []
#eval firstOrNone [0, 12]
```

## 構造体と選択肢の型

構造体はフィールドの組、帰納型はデータの取りうる形を列挙するのに向きます。

```lean
structure Reading where
  id : Nat
  milliVolt : Int
  deriving Repr

inductive Sample where
  | missing
  | saturated
  | measured (reading : Reading)
  deriving Repr

def voltage (s : Sample) : Option Int :=
  match s with
  | .missing | .saturated => none
  | .measured r => some r.milliVolt

#eval voltage (.measured { id := 1, milliVolt := -12 })
```

この `voltage` は欠測と飽和を意図的に区別しなくなります。後で理由が必要なら元の `Sample` を保持するか、`Except` を返します。**型を見て、どの情報を捨てるかが分かる**設計にしましょう。
