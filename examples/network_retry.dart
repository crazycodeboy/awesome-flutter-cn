// From the repository root: dart run examples/network_retry.dart
// A deterministic simulation. No network calls or third-party packages.
import 'dart:async';

class Refresh {
  String value = '缓存';
  String status = '就绪';
  int _generation = 0;

  Future<void> load(Future<String> request, Duration limit) async {
    final mine = ++_generation;
    status = '刷新中';
    try {
      final result = await request.timeout(limit);
      if (mine != _generation) return;
      value = result;
      status = '已更新';
    } on TimeoutException {
      if (mine == _generation) status = '超时，可重试';
    } catch (_) {
      if (mine == _generation) status = '请求失败，可重试';
    }
  }
}

Future<void> main() async {
  final page = Refresh();
  const deadline = Duration(seconds: 2);

  void verify(String step, String value, String status) {
    if (page.value != value || page.status != status) {
      throw StateError('$step: ${page.value}, ${page.status}');
    }
    print('$step → ${page.value} / ${page.status}');
  }

  // The source is deliberately left pending until after the retry.
  final slow = Completer<String>();
  await page.load(slow.future, Duration.zero);
  verify('首次刷新', '缓存', '超时，可重试');
  await page.load(Future.value('新内容'), deadline);
  slow.complete('已超时的响应');
  await slow.future;
  verify('重试后旧响应到达', '新内容', '已更新');

  // Both requests are still valid when the second one starts.
  final first = Completer<String>();
  final previous = page.load(first.future, deadline);
  await page.load(Future.value('最新内容'), deadline);
  first.complete('过期内容');
  await previous;
  verify('两次刷新逆序返回', '最新内容', '已更新');
}
