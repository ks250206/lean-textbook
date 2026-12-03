# Lean 4 実践リファレンス

**[教科書を読む（GitHub Pages）](https://ks250206.github.io/lean-textbook/)**

Lean 4 のプログラミング、証明、仕様検証を学ぶ日本語の参考書です。Astro と Starlight で構築しています。章ごとのコード例と、解答付き演習を収録しています。

## ローカルで読む・ビルドする

Node.js 22 と npm が必要です。

```sh
npm ci
npm run dev
npm run build
```

本文は `src/content/docs/`、ダウンロード用の Lean ソースは `public/examples/` にあります。本文のコード例を変更したら、次のコマンドで章別ファイルを更新して検証できます。検証には Python 3 と、`lean-toolchain` に指定された Lean 4.32.0（Elan）が必要です。

```sh
bash scripts/check-examples.sh
```

Git にはソースのみを置き、ビルド成果物の `dist/` は追跡しません。GitHub Actions は、公開前にすべての Lean 例を固定バージョンで検査し、本文とダウンロード用ファイルのずれがないことを確認します。GitHub Pages には検査を通過したビルドだけを公開します。
