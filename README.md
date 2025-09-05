# sample_builder ワークスペース

このリポジトリは、DartのカスタムBuilderパッケージ「copy_builder」と、その利用例プロジェクト「demo」を含むモノレポ構成です。

## ディレクトリ構成

- `packages/copy_builder/` … Dart用Builderパッケージ本体
- `packages/demo/` … copy_builderの利用例プロジェクト

## 各ディレクトリの概要

### copy_builder

- 任意の`.dart`ファイルをコピーし、`.g.dart`ファイルとして出力するBuilderパッケージ
- prefixなどのカスタマイズが可能
- 再利用・公開を想定した構成
- 詳細は `copy_builder/README.md` を参照

### demo

- copy_builderの利用例
- build.yamlでprefixなどのカスタマイズ例を記載
- 詳細は `demo/README.md` を参照

## セットアップ・動作確認

### 1. 依存関係の取得

```bash
cd copy_builder && dart pub get
cd ../demo && dart pub get
```

### 2. demoプロジェクトでビルド実行

```bash
cd demo
# コード生成
dart run build_runner build
```

### 3. 生成物の確認

- `.g.dart` ファイルが生成され、prefixが反映されていることを確認
