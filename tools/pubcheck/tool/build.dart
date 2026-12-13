import 'dart:convert';
import 'dart:io';
import 'package:flutter_cn_pubcheck/check.dart';

/// Run from tools/pubcheck after dart pub get. All inputs are local.
Future<void> main() async {
  final out = Directory('build')..createSync();
  final js = File('${out.path}/check.js');
  final run = await Process.start(
      Platform.resolvedExecutable,
      [
        'compile',
        'js',
        '-O2',
        '--no-source-maps',
        'web/bridge.dart',
        '-o',
        js.path
      ],
      mode: ProcessStartMode.inheritStdio);
  if (await run.exitCode != 0) throw StateError('Dart compilation failed');
  final config = File('.dart_tool/package_config.json');
  final notices = StringBuffer();
  final licenses = <String, List<String>>{};
  final sdk = File(Platform.resolvedExecutable).parent.parent;
  void add(String name, File file) {
    final text = file.readAsStringSync().trim();
    (licenses[text] ??= []).add(name);
  }

  add('Dart SDK', File('${sdk.path}/LICENSE'));
  for (final p in jsonDecode(config.readAsStringSync())['packages']) {
    if (p['name'] == 'flutter_cn_pubcheck') continue;
    final root = config.absolute.uri.resolve(p['rootUri'] + '/');
    add(p['name'], File.fromUri(root.resolve('LICENSE')));
  }
  licenses.forEach(
      (text, names) => notices.writeln('${names.join(", ")}\n$text\n'));
  const escape = HtmlEscape();
  final source = js.readAsStringSync();
  if (source.toLowerCase().contains('</script'))
    throw StateError('Unexpected closing tag');
  final html = File('web/template.html')
      .readAsStringSync()
      .replaceAll('@@DATE@@', checkedOn)
      .replaceAll('@@COUNT@@', rules.length.toString())
      .replaceFirst('@@EXAMPLE@@',
          escape.convert(File('fixtures/old.yaml').readAsStringSync().trim()))
      .replaceFirst('@@NOTICES@@', escape.convert(notices.toString()))
      .replaceFirst('@@SCRIPT@@', source)
      .replaceAll('\r\n', '\n');
  final file = File('${out.path}/flutter-pubcheck.html')
    ..writeAsStringSync(html);
  stdout.writeln('${file.path} (${file.lengthSync()} bytes)');
}
