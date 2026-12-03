---
title: "命題と証明"
description: "なぜ h : P が証明なのか。型・値・ゴールの関係を具体例で読む。"
sidebar:
  order: 1
---

## `h : P` は「P 型の値 h」。その読み方で合っている

`n : Nat` は「`n` が `Nat` 型の値」という宣言です。`h : P` も構文上は同じです。違いは `P : Prop` と宣言されている点。Lean では **命題を型、その命題の証明を型に属する項**として表します。この対応を「命題と型の対応」と呼びます。

| コード | Lean が受け取るもの | ここでの意味 |
| --- | --- | --- |
| `Nat : Type` | 型 `Nat` | 自然数の値を持つ |
| `n : Nat` | 項 `n` | ある自然数 |
| `P : Prop` | 命題 `P` | 何を証明するか |
| `h : P` | 項 `h` | すでにある `P` の証明 |

重要なのは、**`P : Prop` だけでは P が正しいとは言っていない**こと。ある命題を名前で呼べることと、その証明を持っていることは別です。`h : P` を引数に受け取る定理は、「P の証明を持ってくれば、結果を返せる」という条件付きの定理です。何もないところから P を証明したわけではありません。

## `exact h` は「この証明を使えば、いまのゴールが閉じる」

```lean
example (P : Prop) (h : P) : P := by
  exact h

example (P : Prop) (h : P) : P := h

example (P : Prop) : P → P :=
  fun h => h
```

最初の例を開いて `exact h` の行にカーソルを合わせると、実行前の状態は次の要領で読めます。

```text
P : Prop      -- P という命題がある
h : P         -- P の証明が手元にある
⊢ P           -- ここを埋めたい
```

`exact` は `⇔` ではありません。ゴールに合う証明を渡すタクティクです。二番目の例は同じ証明をタクティクなしで書いたもの。三番目は、引数として受け取った証明をそのまま返す関数です。

## `h.left` / `h.right` は何を取り出す？

```lean
example (P Q : Prop) (h : P ∧ Q) : P :=
  h.left

example (P Q : Prop) (h : P ∧ Q) : Q :=
  h.right

example (P Q : Prop) (h : P ∧ Q) : Q ∧ P := by
  constructor
  · exact h.right
  · exact h.left

example (P Q : Prop) (h : P ↔ Q) (hp : P) : Q :=
  h.mp hp
```

`h : P ∧ Q` は「P の証明と Q の証明を両方持っている」ということ。`h.left` はそのうち P の証明を取り出します。`h.right` は Q の証明です（`h.1` / `h.2` とも書けます）。`h.left` 自体は「h なら P」という関数ではありません。一方で、`fun h : P ∧ Q => h.left` 全体なら、`P ∧ Q → P` の証明になります。

論理積のゴールに `constructor` を使うと、「左を証明」「右を証明」に分かれます。途中で渡す証明の型を見失ったら、変数名ではなく InfoView の `⊢` の右と、手元にある仮定の型を見比べます。`h : P ↔ Q` の場合は `h.mp : P → Q`、`h.mpr : Q → P` が使えます。

## 具体的な判定と一般の証明

```lean
#eval decide ((7 : Nat) ≤ 9)
example : (7 : Nat) ≤ 9 := by decide
example (n : Nat) : n ≤ n + 2 := by omega
```

最初の行は具体例が成り立つか計算して `true` を表示します。二行目は同じ具体的な命題の証明を作ります。三行目は **すべての自然数** に対する証明。何個か入力を試したテストとは、対象が異なります。

**まず試す：** 上の論理積を入れ替える証明で、二つの `exact` の行を逆にすると何が合わなくなるでしょう。正しい順に戻す前に、InfoView で「いま欲しい型」と「渡した項の型」を確かめてください。

関連：[ゴールから証明を組み立てる](../proof-workflow/)・[公式：Propositions and Proofs](https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/)
