---
title: "ゴールから証明を組み立てる"
description: "外側の論理記号から次の一手を選び、型エラーを読む。"
sidebar:
  order: 5
---

## 欲しいものの形から一手目を決める

| ゴール | 最初の手がかり |
| --- | --- |
| `P → Q` | `intro h` で P を受け取って Q を目指す |
| `P ∧ Q` | `constructor` でそれぞれ証明する |
| `P ∨ Q` | `Or.inl` または `Or.inr`。持っている方を渡す |
| `P ↔ Q` | `constructor` で両方向に分ける |
| `∃ x, T x` | まず具体的な候補を渡し、その候補が条件を満たす証明を付ける |
| `a = b` | 同じ項に簡約されるなら `rfl`。そうでなければ使えそうな等式を探す |

逆に、**仮定**が `P ∨ Q` なら、どちらが含まれているか最初はわかりません。`cases` で両方に対応します。「ゴールを作る」と「仮定を分解する」を逆にしないのがコツです。

```lean
example (P Q : Prop) : P ∨ Q → Q ∨ P := by
  intro h
  cases h with
  | inl hp => exact Or.inr hp
  | inr hq => exact Or.inl hq

example : ∃ n : Nat, n + 1 = 3 := by
  exact ⟨2, rfl⟩
```

## `exact` と `apply` の違い

`exact` には、いまのゴールを閉じる完成品を渡します。`apply` には、結論がゴールに合う定理を渡し、その定理を使うためにまだ足りない前提をゴールにします。たとえば以下では `hq` を持っていない段階でも、まず `apply step` と書くと必要な前提が表示されます。

```lean
example (P Q R : Prop) (hp : P) (first : P → Q) (step : Q → R) : R := by
  apply step
  have hq : Q := first hp
  exact hq

example (P Q R : Prop) (hp : P) (first : P → Q) (step : Q → R) : R :=
  step (first hp)
```

## 等式が長くなったら、何を示したか残す

```lean
example (a b c : Nat) (hab : a = b) (hbc : b = c) : a + 1 = c + 1 := by
  calc
    a + 1 = b + 1 := congrArg (fun x : Nat => x + 1) hab
    _ = c + 1 := congrArg (fun x : Nat => x + 1) hbc
```

`congrArg f h` は、等しい二つの値に同じ関数を適用した結果も等しい、という定理です。`calc` を使うと途中の式と使った前提が一対一になります。自動タクティクを使う場合でも、読者が何を仮定したか追えるように中間結果に名前を付ける価値があります。

**練習：** 最初の論理和の例を参考に、`(P ∨ Q) → (P → R) → (Q → R) → R` を証明してください。最初は `intro h onP onQ`。各分岐で使える前提が一つずつ違います。
