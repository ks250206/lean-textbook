---
title: "エラーの読み方・次の一冊"
description: "型エラー、証明のつまずき、公式教材。"
sidebar:
  order: 3
---
## よくあるエラー

| 症状 | 確認すること |
| --- | --- |
| type mismatch | 期待型と実際の型を比較。特に `Nat` / `Int`、`Bool` / `Prop` |
| failed to synthesize | 暗黙の型や型クラスが未確定。空リストや数値に型注釈を加える |
| unknown identifier | import、namespace、名前のつづり、Leanの版を確認 |
| unsolved goals | InfoViewで残った `⊢` と仮定を読む。ゴールごとに補題の形を照合 |
| termination の検査に失敗 | 再帰の引数が小さくなる根拠を点検。構造再帰で表せないなら測度を検討 |
| simp が期待の形で止まらない | `simp only [...]` で使う規則を絞るか、`rw` と `calc` で分ける |

## 何を学ぶかで次の本を選ぶ

- プログラミング中心：[Functional Programming in Lean](https://lean-lang.org/functional_programming_in_lean/)。
- 定理証明の仕組み：[Theorem Proving in Lean 4](https://lean-lang.org/theorem_proving_in_lean4/)。
- 数学を形式化する：[Mathematics in Lean](https://leanprover-community.github.io/mathematics_in_lean/)。
- 名前・構文・厳密な仕様の確認：[Lean Language Reference](https://lean-lang.org/doc/reference/latest/)。
- 公式の学習リンク一覧：[Lean Learn](https://lean-lang.org/learn/)。

実装が正しいかを調べる前に、どの前提で、どの出力に、どこまで言いたいかを一文で書きます。その一文が、Leanのゴールを選ぶ出発点になります。

型の不一致や未解決ゴールの読み方は、[Leanのエラーを読む](../reading-errors/)へ。
