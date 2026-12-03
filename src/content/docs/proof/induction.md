---
title: "場合分けと帰納法"
description: "casesとinductionをリストで比較する。"
sidebar:
  order: 3
---
## 場合分けするだけなら cases

```lean
example (x : Option Nat) : x = none ∨ ∃ n, x = some n := by
  cases x with
  | none => exact Or.inl rfl
  | some n => exact Or.inr ⟨n, rfl⟩
```

`cases` は値の形を分けますが、再帰部分に対する仮定は作りません。

## 一段小さい問題を使うなら induction

```lean
def sizes : List Nat → Nat
  | [] => 0
  | _ :: xs => 1 + sizes xs

theorem sizes_eq_length (xs : List Nat) : sizes xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp [sizes, ih, Nat.add_comm]
```

空リストは計算で終わり、`cons` では `ih : sizes xs = xs.length` が使えます。関数の再帰の向きと証明で使う帰納法を揃えると、次にやるべきことが見えやすくなります。

:::tip
帰納法の途中で自然な仮定が弱すぎる場合、量化の位置を見直します。たとえば累積値について固定されてしまうときは、補題を任意の累積値に一般化します。
:::
