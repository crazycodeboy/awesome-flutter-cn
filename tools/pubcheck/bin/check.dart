import 'dart:convert';
import 'dart:io';
import 'package:flutter_cn_pubcheck/check.dart';

void main(List<String> args) {
  stdout.encoding = utf8;
  stderr.encoding = utf8;
  const usage = 'dart run bin/check.dart [--strict] [--json] <项目目录或 YAML 文件>';
  if (args.contains('--help') || args.contains('-h')) {
    stdout.writeln(usage);
    return;
  }
  final paths = args.where((a) => a != '--strict' && a != '--json').toList();
  final json = args.contains('--json');
  void error(String message) {
    stderr.writeln(json ? jsonEncode({'error': message}) : message);
    exitCode = 2;
  }

  if (paths.length != 1 || paths.single.startsWith('--')) {
    error(usage);
    return;
  }
  try {
    final path = paths.single;
    final file =
        Directory(path).existsSync() ? File('$path/pubspec.yaml') : File(path);
    if (file.lengthSync() > maxChars * 4) {
      error('文件过大，请提供单个 pubspec.yaml。');
      return;
    }
    final result = inspectPubspec(file.readAsStringSync());
    if (json) {
      stdout.writeln(jsonEncode(result));
    } else {
      stdout.writeln(
          '核对了 ${result["checked"]} 个包名，跳过 ${result["skipped"]} 个其他来源。规则日期 $checkedOn');
      if (result['sdkWarning'] != null) stdout.writeln(result['sdkWarning']);
      final matches = result['matches'] as List<Map<String, String>>;
      if (matches.isEmpty)
        stdout.writeln('未命中内置的 ${rules.length} 个停用包。仍需检查版本和平台兼容性。');
      for (final m in matches) {
        stdout.writeln(
            '[${m["section"]}] ${m["package"]} → ${m["replacement"]}\n  ${m["check"]}');
      }
    }
    if (args.contains('--strict') && hasFindings(result)) exitCode = 1;
  } on FileSystemException {
    error('读取失败，请确认路径、权限和 UTF-8 编码。');
  } on FormatException catch (e) {
    error(e.message);
  } catch (_) {
    error('解析失败，请确认文件为有效的 UTF-8 YAML。');
  }
}
