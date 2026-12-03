---
title: "書き換えと simp"
description: "rfl、rw、simp、calc、omegaの使いどころ。"
sidebar:
  order: 2
---
## 変形の粒度を選ぶ

`rfl` は左右が定義を展開・計算すると同じ場合に使います。数学として等しくても、定義上同じとは限りません。たとえば加法の交換法則には定理を使います。

```lean
def bump (n : Nat) := n + 1
example (n : Nat) : bump n = n + 1 := rfl

example (a b : Nat) (h : a = b) : a + 2 = b + 2 := by
  rw [h]

example (xs : List Nat) : xs ++ [] = xs := by
  simp
```

`rw [← h]` は逆向きの書き換え、`rw [h] at hx` は仮定の書き換え。`simp [name]` は指定した定義・補題も使って簡約し、`simp only [name]` は暗黙に使う簡約規則を絞りたいときに使います。

```lean
example (a b : Nat) : a + b + 1 = b + a + 1 := by
  calc
    a + b + 1 = (a + b) + 1 := rfl
    _ = (b + a) + 1 := by rw [Nat.add_comm a b]

example (n : Nat) (h : 2 ≤ n) : 1 < n := by
  omega
```

:::tip
`omega` は自然数・整数の線形算術に便利です。変数どうしの乗算を含む任意の等式が解けるわけではありません。
:::
