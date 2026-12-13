import 'package:pub_semver/pub_semver.dart';
import 'package:yaml/yaml.dart';

const checkedOn = '2026-12-13';

// pub.dev/api/packages/<name> → isDiscontinued and replacedBy.
const rules = <String, (String, String)>{
  'battery': ('battery_plus', '在充电、断电两种状态下检查电量和事件订阅。'),
  'connectivity': ('connectivity_plus', '检查多种网络同时连接的返回值。连上 Wi-Fi 后仍要处理请求超时。'),
  'device_info': ('device_info_plus', '逐平台核对设备字段，测试字段缺失时的展示。'),
  'package_info': ('package_info_plus', '用发布构建核对版本号和构建号。'),
  'share': ('share_plus', '分别测试文本、文件分享和取消操作，平板还要检查弹窗位置。'),
  'sensors': ('sensors_plus', '检查采样间隔和单位，页面退出时取消订阅。'),
  'android_alarm_manager': (
    'android_alarm_manager_plus',
    '用发布构建测试后台回调，检查精确闹钟权限被拒时的行为。'
  ),
  'firebase_admob': ('google_mobile_ads', '先用测试广告单元验证初始化、加载失败和释放流程。'),
  'flutter_markdown': ('flutter_markdown_plus', '用相同文本对比表格、代码块和链接点击行为。'),
  'moor': ('drift', '连同代码生成器一起迁移。先用旧库副本测试升级和查询。'),
  'moor_generator': ('drift_dev', '核对 build_runner 配置，重新生成代码并检查差异。'),
  'moor_flutter': ('drift_sqflite', '面向原 sqflite 后端。核对文件路径，确认升级后能读到旧数据。'),
};

const maxChars = 200000;
const _sections = ['dependencies', 'dev_dependencies', 'dependency_overrides'];
const _sources = {
  'https://pub.dev',
  'https://pub.dev/',
  'https://pub.dartlang.org',
  'https://pub.dartlang.org/'
};

Never _fail(String message) => throw FormatException(message);

String? _sdkWarning(dynamic value) {
  if (value == null) return '缺少 environment.sdk，请手动核对 Dart 版本下限。';
  if (value is! String) _fail('environment.sdk 应为版本约束字符串。');
  VersionConstraint c;
  try {
    c = VersionConstraint.parse(value);
  } on FormatException {
    _fail('无法解析 environment.sdk，请检查版本约束。');
  }
  if (c.isEmpty) _fail('environment.sdk 没有可选版本。');
  final min = c is VersionRange ? c.min : null;
  if (min == null) return '没有明确的 Dart 版本下限，请检查空安全支持。';
  if (min < Version(2, 12, 0)) {
    return 'Dart 下限低于 2.12。先核对空安全迁移，单改版本号无法迁移源码。';
  }
  return null;
}

// Only match names that refer to pub.dev. A path or git fork can have
// the same name, including inside dependency_overrides.
bool _publicSource(dynamic v, String name) {
  if (v == null || v is String) return true;
  if (v is! YamlMap || v.keys.any((k) => k != 'hosted' && k != 'version'))
    return false;
  final h = v['hosted'];
  if (h is YamlMap)
    return (h['name'] ?? name) == name && _sources.contains(h['url']);
  return !v.containsKey('hosted') || _sources.contains(h);
}

/// Reads declarations only. No I/O and no resolution of the target package.
Map<String, Object?> inspectPubspec(String source) {
  if (source.length > maxChars) _fail('文件过大，请仅提供一个 pubspec.yaml（最多 20 万字符）。');
  dynamic doc;
  try {
    doc = loadYaml(source);
  } on YamlException catch (e) {
    final line = (e.span?.start.line ?? 0) + 1;
    _fail('第 $line 行附近的 YAML 格式有误，请检查缩进、引号和重复键。');
  }
  if (doc is! YamlMap ||
      !['name', 'environment', ..._sections].any(doc.containsKey)) {
    _fail('请提供一个 pubspec.yaml，检查文件内容与缩进。');
  }
  final env = doc['environment'];
  if (env != null && env is! YamlMap) _fail('environment 应为映射。');
  final warning = _sdkWarning(env?['sdk']);
  final matches = <Map<String, String>>[];
  var skipped = 0, checked = 0;
  final specs = <String, (String, dynamic)>{};
  for (final section in _sections) {
    final entries = doc[section];
    if (entries == null) continue;
    if (entries is! YamlMap) _fail('$section 应为包名到版本或来源的映射。');
    for (final entry in entries.entries) {
      final key = entry.key;
      if (key is! String || !RegExp(r'^[A-Za-z_]\w*$').hasMatch(key))
        _fail('$section 包名格式有误。');
      specs[key] = (section, entry.value);
    }
  }
  for (final entry in specs.entries) {
    final name = entry.key;
    final (section, spec) = entry.value;
    if (!_publicSource(spec, name)) {
      skipped++;
      continue;
    }
    checked++;
    final rule = rules[name];
    if (rule != null) {
      matches.add({
        'package': name,
        'replacement': rule.$1,
        'section': section,
        'check': rule.$2
      });
    }
  }
  return {
    'checkedOn': checkedOn,
    'checked': checked,
    'skipped': skipped,
    'sdkWarning': warning,
    'matches': matches
  };
}

bool hasFindings(Map<String, Object?> result) =>
    result['sdkWarning'] != null || (result['matches'] as List).isNotEmpty;
