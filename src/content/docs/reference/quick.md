---
title: "構文とタクティク早見表"
description: "型・関数と証明の最小スニペット。"
sidebar:
  order: 1
---
## コード

| やりたいこと | 形 |
| --- | --- |
| 型を表示する | `#check expr` |
| 計算結果を表示する | `#eval expr` |
| 定義を調べる | `#print name` |
| 型注釈 | `(expr : Nat)` |
| 匿名関数 | `fun x => x + 1` |
| パターンで分ける | `match x with ...` |
| 境界外を値で扱う | `xs[i]?` |
| 命題を真偽値にする | `decide (x ≤ y)` |

## 証明

| 状況 | まず使うもの |
| --- | --- |
| 左右が計算・展開で一致 | `rfl` |
| 仮定を受け取る | `intro h` |
| 一致する証明が手元にある | `exact h` |
| 補題の前提を次のゴールにする | `apply lemma` |
| 等式で書き換える | `rw [h]` |
| 既知の簡約規則を適用 | `simp [定義名]` |
| データの形で場合分け | `cases x` |
| 再帰部分にも仮定が必要 | `induction xs` |
| Nat/Intの線形算術 | `omega` |

たとえば、実行可能な `Bool` の式と証明用の `Prop` を結ぶ最小例です。

```lean
def isAccepted (x : Int) : Bool := decide ((0 : Int) ≤ x)

example (x : Int) : isAccepted x = true ↔ 0 ≤ x := by
  simp [isAccepted]
```

構文の正確な仕様やバージョンの差分は [Lean Language Reference](https://lean-lang.org/doc/reference/latest/) を参照してください。
