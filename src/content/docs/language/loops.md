---
title: "ループと let mut"
description: "do、for、break、Id.runを使い分ける。"
sidebar:
  order: 4
---
## Leanでも普通のループを書ける

`let mut` は `do` 内の局所状態を扱う記法です。`Id.run` を使うと、外部 I/O のない関数でもループを書けます。

```lean
def sumBefore (limit : Nat) (xs : List Nat) : Nat := Id.run do
  let mut total := 0
  for x in xs do
    if x ≥ limit then
      break
    total := total + x
  return total

#eval sumBefore 4 [2, 3, 4, 5] -- 5
```

この例では 2 と 3 を加え、4 の判定で終了します。**4 のときにもループ本体には入りますが、加算はしません。** どこで終了条件を見ているかを区別すると、境界のバグを見つけやすくなります。

## どちらで書く？

- **`map` / `filter` / `foldl`**：一律処理、選別、集計。処理の形が名前で伝わるとき。
- **`for` + `let mut`**：途中終了、複数の状態更新、工程順序が読みやすさに直結するとき。
- **再帰的な定義**：構造を分解して考えたいとき。帰納法で扱える仕様の基準実装にも向く。

```lean
def sumFold (xs : List Nat) : Nat :=
  xs.foldl (· + ·) 0

def printResult : IO Unit := do
  IO.println (sumFold [2, 3, 4])

#eval printResult
```

`do` の見た目と、関数の型が表す外部効果は分けて考えます。最初の関数は `Nat` を返し、二つ目は `IO Unit` です。
