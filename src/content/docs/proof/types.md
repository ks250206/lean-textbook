---
title: "ジェネリクス・型クラス・依存型"
description: "型の引数と、値に応じて変わる型。"
sidebar:
  order: 4
---
## 型を引数にする

```lean
def keepFirst {α β : Type} (a : α) (_ : β) : α := a
#check keepFirst 7 "sample"

def explain {α : Type} [ToString α] (x : α) : String :=
  "value = " ++ toString x
#eval explain (12 : Nat)
```

`{α : Type}` は通常推論される暗黙引数、`[ToString α]` はインスタンス探索で埋める引数です。型が決まっても条件を満たすインスタンスが見つからなければ、エラーになります。

## 境界を型に入れる

```lean
def channelLabel : Fin 3 → String
  | ⟨0, _⟩ => "survey"
  | ⟨1, _⟩ => "fine"
  | ⟨2, _⟩ => "reference"

#eval channelLabel ⟨2, by decide⟩

def validCode (n : Nat) : Prop := n < 100
def code7 : { n : Nat // validCode n } :=
  ⟨7, by unfold validCode; decide⟩
#eval code7.val
```

`Fin 3` は 0・1・2 に限られます。添字を受け取るたびにエラー処理する代わりに、入力を受け付けた境界で検査し、検査済みの値を内部へ渡す設計ができます。依存型でも、外から入った値は自動的に妥当になるわけではありません。
