---
title: "演習と解答"
description: "入門から帰納法・仕様検証までの8問。"
sidebar:
  order: 2
---
先に答えを見ずに、新しいファイルで一問ずつ試してください。解答内の補題はそれぞれ独立です。

## 1. 温度の補正

整数の測定値からオフセットを引く `adjust` を定義し、`adjust 5 9` が −4 になることを確認。

<details><summary>解答</summary>

```lean
def adjust (reading offset : Int) : Int := reading - offset
#eval adjust 5 9
example : adjust 5 9 = -4 := rfl
```

</details>

## 2. 空とゼロを区別する

最初の要素がなければ `none`、最初がゼロなら `some 0` を返す。

<details><summary>解答</summary>

```lean
def first (xs : List Int) : Option Int :=
  match xs with
  | [] => none
  | x :: _ => some x
example : first [] = none := rfl
example : first [0] = some 0 := rfl
```

</details>

## 3. ループの境界

入力を左から走査し、初めて奇数が来たところで止める。直前まで通過した個数を返す。

<details><summary>解答</summary>

```lean
def countInitialEvens (xs : List Nat) : Nat := Id.run do
  let mut count := 0
  for x in xs do
    if x % 2 ≠ 0 then break
    count := count + 1
  return count
#eval countInitialEvens [2, 4, 7, 8]
```

</details>

## 4. 仮定の取り出し

`P ∧ Q` から `P` を導く。まず `intro` を使ってみる。

<details><summary>解答</summary>

```lean
example (P Q : Prop) : P ∧ Q → P := by
  intro h
  exact h.1
```

</details>

## 5. 両側の変形

任意の自然数 `n` に対し `n + 2 = 2 + n` を証明し、`rfl` とは異なる理由を説明。

<details><summary>解答</summary>

```lean
example (n : Nat) : n + 2 = 2 + n :=
  Nat.add_comm n 2
```

交換法則を使った証明です。`n` が変数のままでは、両辺は定義展開だけで同じ形になるとは限りません。

</details>

## 6. 0だけ足しても長さは変わらない？

これは「長さは元と同じ」ではなく「元より1大きい」が正しい。末尾に要素 0 を追加する関数について長さを証明する。

<details><summary>解答</summary>

```lean
def appendZero (xs : List Nat) := xs ++ [0]
example (xs : List Nat) : (appendZero xs).length = xs.length + 1 := by
  simp [appendZero]
```

</details>

## 7. 帰納法で長さを数える

標準の `length` を使わずに実装し、その後 `List.length` と一致することを証明。

<details><summary>解答</summary>

```lean
def items : List Nat → Nat
  | [] => 0
  | _ :: xs => items xs + 1

example (xs : List Nat) : items xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [items, ih]
```

</details>

## 8. 上限以下だけ残す

[フィルタの実例](../../verification/data-filter/) を上限版へ。出力に含まれることと、入力に含まれ上限以下であることが同値だと証明する。

<details><summary>解答</summary>

```lean
def atMost (hi : Int) (xs : List Int) :=
  xs.filter (fun x => decide (x ≤ hi))

example (y hi : Int) (xs : List Int) :
    y ∈ atMost hi xs ↔ y ∈ xs ∧ y ≤ hi := by
  simp [atMost]
```

</details>

## 9. 左の証明だけを使う

`h : P ∧ Q` と `step : P → R` があるとき、`R` を示してください。`exact h` が使えない理由を、型で説明してみましょう。

<details><summary>解答</summary>

```lean
example (P Q R : Prop) (h : P ∧ Q) (step : P → R) : R := by
  exact step h.left
```

`h.left : P` を `step` に渡して初めて `R` になります。

</details>

## 10. 二つの入力がそろった時だけ足す

`Option Nat` の二つの入力から和を求め、どちらかが `none` なら `none` を返してください。パターンマッチで書いたあと、`do` に書き換えてみましょう。

<details><summary>解答</summary>

```lean
def addPresent (a b : Option Nat) : Option Nat := do
  let x ← a
  let y ← b
  pure (x + y)

example : addPresent (some 5) (some 2) = some 7 := rfl
example : addPresent (some 5) none = none := rfl
```

</details>

## 11. 値の範囲を型に入れる

百分率を表す構造体を作り、`value ≤ 100` が常に成り立つようにしてください。101 を受け取ったときの処理も、型に出してください。

<details><summary>解答</summary>

```lean
structure Percent where
  value : Nat
  inRange : value ≤ 100

def Percent.parse (n : Nat) : Option Percent :=
  if h : n ≤ 100 then some ⟨n, h⟩ else none

example (p : Percent) : p.value ≤ 100 := p.inRange
example : (Percent.parse 101).isNone = true := rfl
example : (Percent.parse 100).isSome = true := rfl
```

101 は入力としては受け取れますが、`Percent` には変換できません。

</details>

## 12. 境界値だけでなく、任意の入力を保証する

`n` が上限 `limit` 以下なら、その値を採用する関数を作ります。ちょうど上限の値はテストし、それとは別に「上限以下は必ず採用する」をすべての入力に対して証明してください。

<details><summary>解答</summary>

```lean
def acceptAtMost (limit n : Nat) : Option Nat :=
  if n ≤ limit then some n else none

example : acceptAtMost 10 10 = some 10 := rfl

theorem enough_accepts (limit n : Nat) (h : n ≤ limit) :
    acceptAtMost limit n = some n := by
  simp [acceptAtMost, h]
```

</details>
