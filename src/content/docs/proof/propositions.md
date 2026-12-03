---
title: "命題と証明"
description: "ゴール、仮定、intro / exact / constructor。"
sidebar:
  order: 1
---
## 定理は、証明を値として持つ定義

`P : Prop` が命題なら `h : P` はその証明です。`P → Q` は「P の証明を受け取り、Q の証明を返す」と読めます。

```lean
example (P Q : Prop) (h : P ∧ Q) : Q ∧ P := by
  constructor
  · exact h.2
  · exact h.1

example (P : Prop) : P → P := by
  intro h
  exact h
```

`intro` はゴールの仮定を文脈に移し、`constructor` は論理積のゴールを二つに分け、`exact` はその場でゴールと同じ型の証明を渡します。InfoViewの `⊢` の右が証明すべき式です。

## 具体的な判定と一般の証明

```lean
#eval decide ((7 : Nat) ≤ 9)
example : (7 : Nat) ≤ 9 := by decide
example (n : Nat) : n ≤ n + 2 := by omega
```

`decide` は判定手続きで計算できる具体例に向きます。任意の `n` については、知っている定理や算術のタクティクを使います。
