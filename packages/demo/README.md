
# demo

copy_builderの利用例プロジェクトです。

## 構成

- `lib/` … サンプルDartコード
- `test/` … サンプルテストコード
- `build.yaml` … copy_builderの設定例

## 使い方

### 1. 依存関係を取得

```bash
dart pub get
```

### 2. コード生成

```bash
dart run build_runner build
```

### 3. 生成物の確認

- `.g.dart` ファイルが生成され、prefixが反映されていることを確認

## カスタマイズ例

`build.yaml`の`prefix`オプションを変更することで、生成ファイルの先頭に任意の文字列を挿入できます。

## 注意

- 生成ファイル（.g.dart）は不要になったら `find lib test -name '*.g.dart' -delete` で削除できます。
