import 'dart:convert';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';
import 'package:flutter_cn_pubcheck/check.dart';

JSString _check(JSString input) {
  try {
    return jsonEncode(inspectPubspec(input.toDart)).toJS;
  } on FormatException catch (e) {
    return jsonEncode({'error': e.message}).toJS;
  } catch (_) {
    return jsonEncode({'error': '解析失败，请检查 YAML 格式。'}).toJS;
  }
}

void main() {
  globalContext['inspectPubspec'] = _check.toJS;
}
