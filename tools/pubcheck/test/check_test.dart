import 'dart:convert';
import 'dart:io';
import 'package:flutter_cn_pubcheck/check.dart';

void expect(bool ok, String note) {
  if (!ok) throw StateError(note);
}

void main() {
  final sample = File('fixtures/old.yaml').readAsStringSync();
  final report = inspectPubspec(sample);
  expect((report['matches'] as List).length == 4 && report['skipped'] == 1,
      'example');
  expect(report['sdkWarning'] != null, 'pre-null safety');
  for (final sdk in ['>=2.12.0 <3.0.0', '^2.19.0', '3.4.0', '^3.4.0']) {
    expect(!hasFindings(inspectPubspec("environment: {sdk: '$sdk'}")), sdk);
  }
  for (final sdk in ['any', '>=2.0.0-dev.68.0 <3.0.0', '^2.11.0']) {
    expect(hasFindings(inspectPubspec("environment: {sdk: '$sdk'}")), sdk);
  }
  expect(rules.length == 12, 'documented coverage');
  for (final name in rules.keys) {
    final m = inspectPubspec('dependencies: {$name: any}')['matches'] as List;
    expect(m.single['replacement'] == rules[name]!.$1, name);
  }
  final other = inspectPubspec('''
environment:
  sdk: ^3.4.0
dependencies:
  battery: {git: https://example.invalid/pkg}
  share: any
  moor: {hosted: https://example.invalid}
  flutter: {sdk: flutter}
  connectivity: {hosted: {name: private, url: https://pub.dev}}
  sensors: {hosted: https://pub.dev, version: any}
dev_dependencies:
  moor_generator: ^4.6.0
dependency_overrides:
  share: {path: ../my_share}
  moor_generator: any
''');
  final rows = other['matches'] as List;
  expect(other['skipped'] == 5 && other['checked'] == 2 && rows.length == 2,
      'source filtering');
  expect(rows.first['replacement'] == 'sensors_plus', 'public hosted');
  expect(rows.last['section'] == 'dependency_overrides', 'override wins');
  expect(!jsonEncode(other).contains('example.invalid'), 'no source URLs');
  for (final bad in [
    '',
    ' ---\n',
    'a: b',
    '[not, a, pubspec]',
    'name: [secret',
    'dependencies: []',
    'dependencies: {x: 1, x: 2}',
    'environment: {sdk: bad}',
    'name: ${"x" * maxChars}'
  ]) {
    try {
      inspectPubspec(bad);
      throw StateError('missing parse error');
    } on FormatException catch (e) {
      expect(!e.message.contains('secret'), 'no lines in diagnostics');
    }
  }
  for (final (path, code) in [
    ('fixtures/old.yaml', 1),
    ('.', 0),
    ('fixtures/missing.yaml', 2)
  ]) {
    final p = Process.runSync(Platform.resolvedExecutable,
        ['bin/check.dart', '--json', '--strict', path],
        stdoutEncoding: utf8, stderrEncoding: utf8);
    expect(p.exitCode == code, 'exit code for $path');
    final json = jsonDecode(code == 2 ? p.stderr : p.stdout);
    expect(
        json is Map &&
            (code == 2
                ? json.containsKey('error')
                : json['checkedOn'] == checkedOn),
        'JSON for $path');
  }
  stdout.writeln(
      'PASS · example, SDK, ${rules.length} replacements, sources, overrides, invalid input, CLI');
}
