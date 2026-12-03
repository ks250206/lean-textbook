---
title: "リスト・配列・再帰"
description: "構造再帰、fold、境界外アクセス。"
sidebar:
  order: 3
---
## まず標準の操作を使う

高階関数を使うと「各要素に何をするか」「どれを残すか」が見えます。`List` は先頭と残りに分ける再帰を、`Array` は添字アクセスを中心にした処理を表しやすい型です。

```lean
#eval [1, 2, 3].map (fun x : Nat => x * 10)
#eval ([1, 4, 7] : List Nat).filter (fun x => decide (4 ≤ x))
#eval ([1, 2, 3] : List Nat).foldl (fun acc x => acc + x) 0

def energies : Array Nat := #[3, 7, 9]
#eval energies[1]? -- some 7
#eval energies[10]? -- none
```

## 再帰は小さい問題に進める

`x :: xs` の `xs` は元のリストの部分なので、以下の再帰は停止を検査しやすい形です。

```lean
def countPositive : List Int → Nat
  | [] => 0
  | x :: xs => (if 0 < x then 1 else 0) + countPositive xs

#eval countPositive [-1, 0, 2, 4]
```

添字アクセスでは、外れが正常なら `xs[i]?`、範囲内を保証できるなら証明付きの `xs[i]'h` を使います。`xs[i]!` は境界外を正常なデータ欠測として扱うための記法ではありません。
