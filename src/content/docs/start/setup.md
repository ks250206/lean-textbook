---
title: "環境を用意する"
description: "VS Code、elan、Lakeの役割と最初の実行。"
sidebar:
  order: 1
---
## まずブラウザで試す

インストール前なら [Lean4Web](https://live.lean-lang.org/) で短い例を試せます。ブラウザ側の Lean バージョンは選択中のプロジェクトによって変わります。本書の検証対象は **Lean 4.32.0** です。

## 手元では VS Code + Lean 4 拡張

[Lean公式のセットアップ](https://lean-lang.org/install/) に沿って VS Code と Lean 4 拡張を入れます。拡張の案内からバージョン管理ツール **elan** を入れると、ディレクトリの `lean-toolchain` に指定した Lean を使えます。

```bash
lean --version
lake --version
lake new FirstLean
cd FirstLean
```

本書と同じ版を使うなら、作業ディレクトリの `lean-toolchain` に次の1行を書きます。既存プロジェクトの版は、依存ライブラリとの互換性を調べる前に変えないでください。

```text
leanprover/lean4:v4.32.0
```

新しい `Scratch.lean` に以下を書いてください。

```lean
#check Nat
#eval (20 + 22 : Nat)
example : (20 + 22 : Nat) = 42 := rfl
```

- **InfoView**：カーソル位置で型、診断、証明の残りのゴールを見る。
- **lean**：単体のファイルを検査する。例：`lean Scratch.lean`。
- **Lake**：プロジェクトの依存解決とビルドを行う。依存付きの単体ファイルなら、プロジェクト内で `lake env lean Scratch.lean` を使う。

:::tip
コードが赤いときは、最初のエラーを先に直します。ひとつの型エラーから後続の赤線が連鎖することがあります。
:::
