---
title: "テスト・型・証明を使い分ける"
description: "測定データの処理を題材に、何を検査できて何が残るかを見る。"
sidebar:
  order: 4
---

## 「対象外」と「測定失敗」は同じか

測定ログから後段の解析へ渡すデータを選ぶとします。判定基準を満たさないが値は有効な測定と、測定そのものが失敗した記録は区別します。`Option Int` 一つで両方を `none` にすると、理由が後からわかりません。

```lean
inductive Acquisition where
  | measured (value : Int)
  | failed
  deriving Repr

inductive Decision where
  | accept (value : Int)
  | unused (value : Int)
  | failed
  deriving Repr, DecidableEq

def classify (lo : Int) : Acquisition → Decision
  | .failed => .failed
  | .measured x => if lo ≤ x then .accept x else .unused x

#eval ([.measured 8, .failed, .measured 4] : List Acquisition).map (classify 5)
-- [Decision.accept 8, Decision.failed, Decision.unused 4]
```

型で分類を区別しましたが、まだ「しきい値未満を採用しない」は証明していません。分類の実装を反転させても、戻り値の型だけなら満たせるからです。そこで採用条件を命題にします。

```lean
theorem accepted_meets_threshold {lo x y : Int}
    (h : classify lo (.measured x) = .accept y) : lo ≤ y := by
  by_cases ok : lo ≤ x
  · simp [classify, ok] at h
    rw [← h]
    exact ok
  · simp [classify, ok] at h

theorem failed_is_distinct (lo : Int) :
    classify lo .failed = .failed := rfl

example : classify 5 (.measured 5) = .accept 5 := by decide
```

この証明は「採用された値がしきい値以上」という**健全性**を示します。これだけでは「採用すべき測定をすべて拾う」という**完全性**は示しません。すべてを `.unused` としても健全性に違反しないからです。また、入力が実験の意図どおりに読み込まれたかや、しきい値が科学的に妥当かは別問題です。

| 手段 | 何を確認するか | 例 |
| --- | --- | --- |
| 型 | 記録に何が入るか | 失敗と未使用を別の形にする |
| 実行・境界値テスト | 代表例でどう動くか | しきい値ちょうど、直下、欠測 |
| 定理 | 前提を満たすすべての入力で成り立つこと | 採用した値はしきい値以上 |
| 入出力を通したテスト | 外部データと実装がつながること | CSV の単位・欠測値・丸め・列対応 |

**練習：** `lo ≤ x` なら `classify lo (.measured x) = .accept x` になる定理も書いてみてください。型やテストを増やすか、定理を足すかは「どの誤りを防ぎたいか」から決めると選びやすくなります。

関連：[測定値フィルタの仕様検証](../data-filter/)・[仕様と実装を分ける](../specification/)
