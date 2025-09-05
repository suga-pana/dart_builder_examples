
# copy_builder

Dart用のカスタムBuilderパッケージです。
指定した`.dart`ファイルをコピーし、`.g.dart`ファイルとして出力します。
prefixなどのカスタマイズも可能です。

## 特徴

- 任意のDartファイルをコピーして`.g.dart`ファイルを生成
- prefix（ファイル先頭に挿入する文字列）を利用側でカスタマイズ可能
- build_runner対応

## 使い方

### 1. pubspec.yamlに依存を追加

```yaml
dependencies:
 copy_builder:
  path: ../copy_builder
dev_dependencies:
 build_runner: ^2.0.0
```

### 2. build.yamlでBuilderを指定

利用側プロジェクトの`build.yaml`例：

```yaml
targets:
 $default:
  sources:
   - lib/**.dart
   - test/**.dart
  builders:
   copy_builder|copy_builder:
    generate_for:
     - lib/**.dart
     - test/**.dart
    options:
     prefix: "// 任意のprefix\n"
```

### 3. build_runnerで生成

```bash
dart run build_runner build
```

## カスタマイズ例

- `prefix` … 生成ファイルの先頭に挿入する文字列
