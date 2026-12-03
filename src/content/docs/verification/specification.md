---
title: "仕様と実装を分ける"
description: "事前条件・事後条件と、他言語への保証の届く範囲。"
sidebar:
  order: 1
---
## まず何を保証するかを書く

「測定値を添字で取り出す」関数なら、正常系と異常系を一つの契約にできます。下は同じ考えを最小のリスト処理で示した例です。

```lean
def readFirst (xs : List Int) : Option Int :=
  match xs with
  | [] => none
  | x :: _ => some x

theorem readFirst_empty : readFirst [] = none := rfl

theorem readFirst_cons (x : Int) (xs : List Int) :
    readFirst (x :: xs) = some x := rfl
```

- **事前条件**：呼び出し側に何を要求するか。例：添字が配列長より小さい。
- **事後条件**：呼び出し結果に何が言えるか。例：返した値は指定添字の要素。
- **不変条件**：反復途中でも保つ関係。例：累積値は処理済み区間の合計。
- **等価性**：最適化した実装が、参照実装と任意の入力で同じ結果を返すこと。

```lean
def sumTail (acc : Nat) : List Nat → Nat
  | [] => acc
  | x :: xs => sumTail (acc + x) xs

def sumSpec : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumSpec xs

theorem sumTail_eq (xs : List Nat) (acc : Nat) :
    sumTail acc xs = acc + sumSpec xs := by
  induction xs generalizing acc with
  | nil => simp [sumTail, sumSpec]
  | cons x xs ih =>
    simp [sumTail, sumSpec, ih, Nat.add_assoc]
```

## RustやPythonに同じ条件を書けば証明になる？

**条件を書くだけでは外部コードを検証したことにはなりません。** Leanで証明した定理は、その定理の中に登場する Lean の定義に対して成立します。外部実装に結びつけるには、対象の意味論のモデル化、証明済みの変換、または外部結果を検査できるチェック器などが別途必要です。

最初は、Leanの参照実装と既存のPython/Rust実装で同じテスト入力を比較する方法が現実的です。これは**差分テスト**であって、全入力に対する証明ではありません。整数のオーバーフロー、浮動小数点、欠測、例外、単位は、言語をまたぐ際に特に差が出やすい箇所です。
