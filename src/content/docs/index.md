---
title: "Lean 4 実践リファレンス"
description: "プログラムを書き、小さな定理を証明し、仕様をコードに結びつける日本語参考書。"
sidebar:
  order: 0
---
<div class="book-lead">
<p class="book-kicker">LEAN 4 / 日本語実践ガイド</p>
<p class="book-statement">関数を書く。<br />その振る舞いを証明する。</p>
<p>型と評価から、帰納法、ループ、データ処理の仕様検証まで。手で動かす例と、あとから引けるリファレンスを一冊に。</p>
</div>

## どこから読む？

| やりたいこと | 最初のページ |
| --- | --- |
| 初めて Lean を動かす | [環境を用意する](./start/setup/) |
| 普通の言語として使いたい | [型・値・関数](./language/basics/) → [ループと let mut](./language/loops/) |
| 証明の読み書きをしたい | [命題と証明](./proof/propositions/) → [書き換えと simp](./proof/rewriting/) |
| Python や Rust の仕様を検証したい | [仕様と実装を分ける](./verification/specification/) |
| すぐに試して理解したい | [演習と解答](./reference/exercises/) |

## 手を動かす3つのコース

- **証明がはじめて：** [命題と証明](./proof/propositions/) → [ゴールから証明を組み立てる](./proof/proof-workflow/) → [演習](./reference/exercises/)。
- **アプリを書きたい：** [型・値・関数](./language/basics/) → [Option・Except・IO](./language/effects/) → [型で不正な入力を防ぐCRUD](./projects/typed-crud/)。
- **実験データを扱いたい：** [テスト・型・証明を使い分ける](./verification/testing-boundaries/) → [測定値フィルタ](./verification/data-filter/) → [仕様と実装を分ける](./verification/specification/)。

## この本の使い方

各章のコードは、特記がない限り先頭に `import Std` を置き、章ごとに新しい `.lean` ファイルに貼って上から順に試します。数学のための追加ライブラリ Mathlib は必須ではありません。実行は `#eval`、型は `#check`、振る舞いの保証は `example` で確認します。

最初は「関数がどんな値を返すか」、次に「任意の入力でも保証できるか」を区別するだけで十分です。たとえば [測定値のフィルタ](./verification/data-filter/) では、例を数個試すだけでなく、採用した値がすべてしきい値を満たすことを証明します。

```lean
def increment (n : Nat) : Nat := n + 1

#eval increment 41
example (n : Nat) : increment n > n := by
  unfold increment
  omega
```

[対話環境を準備する](./start/setup/) · [章ごとの .lean ファイル一覧](./reference/downloads/)
