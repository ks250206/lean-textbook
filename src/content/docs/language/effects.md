---
title: "Option・Except・IO と do"
description: "ない、失敗する、外部とやり取りする。違いを型に出す。"
sidebar:
  order: 5
---

## 同じ do でも、同じことはしていない

| 結果の型 | 表現すること | 例 |
| --- | --- | --- |
| `Option α` | 値がないかもしれない | ID で検索したが見つからない |
| `Except ε α` | 失敗の理由を返せる | 入力が空欄か、数字でないか |
| `IO α` | 実行時に外部とやり取りする | ファイル・端末・ネットワーク |

`let x ← …` は、右辺の計算から値を取り出し、その型が定めるルールで後続に進みます。`Option` では `none` が出た時点で後続を飛ばします。`Except` では `.error` をそのまま伝えます。`IO` では外部操作の順番をつなげます。Scala の for 内包や Rust の `?` を知っているなら、まず `Option`・`Except` の途中終了から試すと読みやすくなります。

```lean
def sumFields (left right : String) : Option Nat := do
  let a ← left.toNat?
  let b ← right.toNat?
  pure (a + b)

#eval sumFields "17" "3"  -- some 20
#eval sumFields "17" "X"  -- none

def parseCount (raw : String) : Except String Nat :=
  match raw.toNat? with
  | some n => .ok n
  | none => .error s!"個数が自然数ではありません: {raw}"

def sumCounts (left right : String) : Except String Nat := do
  let a ← parseCount left
  let b ← parseCount right
  pure (a + b)

#eval sumCounts "17" "X"
```

`pure (a + b)` はその型での成功を作ります。ここでは `some` または `.ok` に相当します。`let a := ...` なら右辺を普通の値として束縛するので、`left.toNat?` から取り出さず `Option Nat` のままです。

## IO は端に置く

```lean
def showCount (raw : String) : IO Unit :=
  match raw.toNat? with
  | some n => IO.println s!"件数: {n}"
  | none => IO.println "件数を読めませんでした"

#eval showCount "12"
```

入力を検査する関数は純粋なままにし、その結果の表示や保存だけを `IO` にすると、検査を単独で試せます。次の [CRUDの実例](../../projects/typed-crud/) では、Webフレームワークを使わずに、データと操作の型を先に決めます。

参考：[Functional Programming in Lean](https://lean-lang.org/functional_programming_in_lean/)
