---
title: "プロジェクトとライブラリ"
description: "Lake、import、Std、Mathlib、監査の入口。"
sidebar:
  order: 3
---
## プロジェクトでの最小ファイル構成

```text
FirstLean/
  lean-toolchain         使用する Lean の版
  lakefile.toml          パッケージとターゲットの設定
  FirstLean/             ライブラリのモジュール
  FirstLean.lean         ライブラリの入口
  Main.lean              実行ファイルの入口
```

Lake のテンプレートと版によって構成は変わります。 `import FirstLean.Filters` に対応するファイルは通常 `FirstLean/Filters.lean` です。 `namespace` は名前の衝突を避ける仕組みで、ファイルの配置とは別に考えます。

```bash
lake build
lake env lean Scratch.lean
```

## Std と Mathlib

本書は `import Std` で再現できます。Mathlibは数学の型、定理、タクティクを広く追加します。必要になったら [Mathlib 公式ドキュメント](https://leanprover-community.github.io/) に沿って、プロジェクトに記録する依存と Lean の版を揃えます。キャッシュが使える構成では、依存の再ビルドを省略できます。

## 証明の依存を調べる

```lean
theorem sameReading (x : Int) : x = x := rfl
#print axioms sameReading
```

`#print axioms` は、宣言が依存する公理の確認に使えます。`sorry` の警告を無視したファイルは、検証済みとして提出しないでください。再現用プロジェクトでは、バージョンと依存を固定し、CIでも `lake build` や対象ファイルの検査を行います。
