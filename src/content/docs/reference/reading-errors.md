---
title: "Leanのエラーを読む"
description: "型の不一致、未解決ゴール、型推論の曖昧さを最小例で切り分ける。"
sidebar:
  order: 5
---

## まず「失敗した場所」と「期待された型」を見る

| 表示 | 何が起きている？ | 最初に調べること |
| --- | --- | --- |
| `type mismatch` | 書いた式の型と必要な型が違う | `#check` で式を小さくして型を調べる |
| `unsolved goals` | 証明の途中で残ったゴールがある | InfoView の `⊢` と仮定を読む |
| `unknown identifier` | 名前が見える範囲にない | 綴り、名前空間、`import`、タクティクの分岐を確認 |
| `failed to synthesize` | 型クラスの実装を推論できない | 型を明示して、必要なインスタンスの型を確認 |

たとえば `P Q : Prop`、`hp : P`、`bridge : P → Q` のときにゴールが `Q` なら、`exact hp` は通りません。 `hp` の型は `P` だからです。`exact bridge hp` なら `bridge hp : Q` となります。

```lean
example (P Q : Prop) (hp : P) (bridge : P → Q) : Q := by
  fail_if_success exact hp
  exact bridge hp
```

`fail_if_success` は、内側のタクティクが**失敗すること**を確かめるための道具です。上の例で `fail_if_success` を外すと、実際の型不一致を表示できます。演習用ファイルにはコンパイルが通る例だけを残しています。

## 引数が足りないか、型が曖昧かを切り分ける

```lean
#check List.map
#check (List.map (fun x : Nat => x + 1))
#check (List.map (fun x : Nat => x + 1) [1, 2, 3])

def emptyCounts : List Nat := []
def missingCount : Option Nat := none
```

`List.map f` はリストではなく、リストを受け取る関数です。次の引数まで渡すとリストになります。`[]` や `none` を入力して型推論で迷ったときは、欲しい型を左に書くと解決しやすくなります。

## simp で何が残るか見る

`simp` は定理検索万能ツールではなく、書き換えの規則に従って式を簡単にします。期待どおりでなければ、自作関数の定義を `simp [関数名]` で明示し、それでも残るゴールを読んでください。証明全体を一気に書き換えるより、`have` で中間目標を一つ固定すると、何が足りないか見えます。

**診断の順番：** いちばん上のエラーを一つ直す → InfoView を見る → 式を `#check` まで切り出す。後続のエラーは、最初の一箇所の失敗が連鎖しているだけの場合があります。

関連：[書き換えと simp](../../proof/rewriting/)・[ゴールから証明を組み立てる](../../proof/proof-workflow/)
