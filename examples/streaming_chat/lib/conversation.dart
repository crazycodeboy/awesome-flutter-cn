import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';

typedef ReplySource = Stream<String> Function(String question);

enum Phase { ready, receiving, failed, stopped }

/// A single active turn. Retrying replaces the reply, never the question.
class Conversation extends ChangeNotifier {
  Conversation(this.source);

  final ReplySource source;
  final chat = InMemoryChatController(
    messages: [
      const Message.text(
        id: 'welcome',
        authorId: 'guide',
        text: '试着问“相册怎么选？”或“路由怎么选？”。也可以点「模拟断线」，看看半条消息如何恢复。',
      ),
    ],
  );
  Phase phase = Phase.ready;
  bool get busy => phase == Phase.receiving;
  bool get canRetry => phase == Phase.failed || phase == Phase.stopped;
  int remainingPages = 2;

  StreamSubscription<String>? _subscription;
  int _attempt = 0;
  int _turn = 0;
  String _question = '';
  String _answer = '';

  void loadOlder() {
    if (remainingPages == 0) return;
    final page = remainingPages--;
    final (question, answer) = page == 2
        ? ('怎么听按钮音效？', '可以用 audioplayers，离开页面时释放播放器。')
        : ('旧项目从哪里开始？', '先读 pubspec.yaml 和锁文件，再查停用包。');
    unawaited(
      chat.insertAllMessages(
        [
          Message.text(id: 'q-old-$page', authorId: 'me', text: question),
          Message.text(id: 'a-old-$page', authorId: 'guide', text: answer),
        ],
        index: 0,
        animated: false,
      ),
    );
    notifyListeners();
  }

  void send(String input, {bool simulateFailure = false}) {
    if (busy || input.trim().isEmpty) return;
    _turn++;
    _question = input.trim();
    unawaited(
      chat.insertAllMessages([
        Message.text(id: 'q-$_turn', authorId: 'me', text: _question),
        Message.text(id: 'a-$_turn', authorId: 'guide', text: '思考中…'),
      ]),
    );
    _listen(simulateFailure ? interruptedReply : source);
  }

  void retry() {
    if (!canRetry) return;
    _replace('重新生成中…');
    _listen(source);
  }

  void _listen(ReplySource reply) {
    final ticket = ++_attempt;
    _answer = '';
    phase = Phase.receiving;
    notifyListeners();
    // Convert a synchronous source error into a stream error as well.
    _subscription = Stream<String>.fromIterable([_question])
        .asyncExpand(reply)
        .listen(
          (part) {
            if (ticket != _attempt || part.isEmpty) return;
            _answer += part;
            _replace(_answer);
          },
          onError: (Object error) {
            if (ticket == _attempt) _finish(Phase.failed);
          },
          onDone: () {
            if (ticket == _attempt) {
              _finish(_answer.trim().isEmpty ? Phase.failed : Phase.ready);
            }
          },
          cancelOnError: true,
        );
  }

  void stop() {
    if (busy) _finish(Phase.stopped);
  }

  void _finish(Phase next) {
    ++_attempt;
    final old = _subscription;
    _subscription = null;
    if (old != null) unawaited(old.cancel());
    phase = next;
    if (next != Phase.ready) {
      final reason = next == Phase.stopped ? '已停止' : '回复中断';
      _replace(_answer.isEmpty ? reason : '$_answer\n〔$reason〕');
    }
    notifyListeners();
  }

  void _replace(String text) {
    final id = 'a-$_turn';
    final old = chat.messages.lastWhere((item) => item.id == id);
    unawaited(
      chat.updateMessage(
        old,
        Message.text(id: id, authorId: 'guide', text: text),
      ),
    );
  }

  @override
  void dispose() {
    ++_attempt;
    unawaited(_subscription?.cancel());
    chat.dispose();
    super.dispose();
  }
}

/// Local fragments only. The deliberately broken stream fails after two pieces.
Stream<String> interruptedReply(String question) async* {
  yield* sampleReply(question).take(2);
  throw StateError('模拟断线');
}

Stream<String> sampleReply(String question) async* {
  final parts = question.contains('路由')
      ? [
          '要把详情页分享给别人？',
          '先用 /books/42 测试冷启动。',
          '以 URL 组织页面时看 go_router，',
          '偏好生成路由类时看 auto_route。',
          '最后别忘了测返回键。',
        ]
      : question.contains('相册')
      ? [
          '只想换头像？',
          '用 image_picker 调起系统选择器。',
          '如果要自己排缩略图、分页和筛选，',
          '再考虑 photo_manager。',
          '记得测试只允许访问部分照片的情况。',
        ]
      : [
          '这是本地模拟回复，',
          '不会把你的问题发给模型。',
          '输入“相册”或“路由”可以查看选型举例。',
          '也可以在回复过程中点「停止」。',
        ];
  for (final part in parts) {
    await Future<void>.delayed(const Duration(milliseconds: 540));
    yield part;
  }
}
