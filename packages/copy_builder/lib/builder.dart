import 'dart:async';
import 'package:build/build.dart';

/// .dartファイルをコピーして.g.dartファイルを生成するBuilder
/// BuilderOptionsで出力ファイル名や埋め込む文字列をカスタマイズ可能
class CopyBuilder implements Builder {
  final String outputExtension;
  final String prefix;

  CopyBuilder(BuilderOptions options)
    : outputExtension =
          options.config['output_extension'] as String? ?? '.g.dart',
      prefix = options.config['prefix'] as String? ?? '';

  @override
  final buildExtensions = const {
    '.dart': ['.g.dart'],
  };

  @override
  Future<void> build(BuildStep buildStep) async {
    final inputId = buildStep.inputId;
    final content = await buildStep.readAsString(inputId);
    final outputId = inputId.changeExtension(outputExtension);
    final outputContent = prefix + content;
    await buildStep.writeAsString(outputId, outputContent);
  }
}

Builder copyBuilder(BuilderOptions options) => CopyBuilder(options);
