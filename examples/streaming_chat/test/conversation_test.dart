import 'dart:async';

import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:streaming_chat/conversation.dart';
import 'package:streaming_chat/main.dart';

String answer(Conversation demo) =>
    (demo.chat.messages.last as TextMessage).text;

void main() {
  test('空输入不发送，连续提交只创建一组消息', () async {
    final demo = Conversation((_) => Stream.fromIterable(['甲', '', '乙']));
    addTearDown(demo.dispose);
    demo.send('   ');
    expect(demo.chat.messages, hasLength(1));
    demo.send('选型');
    demo.send('重复');
    await pumpEventQueue();
    expect(demo.phase, Phase.ready);
    expect(demo.chat.messages, hasLength(3));
    expect(answer(demo), '甲乙');
    demo.retry();
    expect(demo.chat.messages, hasLength(3));
  });

  test('分页只前插，不能覆盖正在接收的回复', () async {
    final source = StreamController<String>();
    final demo = Conversation((_) => source.stream);
    addTearDown(demo.dispose);
    demo.send('相册');
    source.add('开头');
    await pumpEventQueue();
    demo.loadOlder();
    demo.loadOlder();
    demo.loadOlder();
    source.add('结尾');
    await source.close();
    await pumpEventQueue();
    final ids = demo.chat.messages.map((m) => m.id);
    expect(ids, [
      'q-old-1',
      'a-old-1',
      'q-old-2',
      'a-old-2',
      'welcome',
      'q-1',
      'a-1',
    ]);
    expect(answer(demo), '开头结尾');
  });

  test('断线保留部分内容，重试复用同一组 ID，清空旧片段', () async {
    var calls = 0;
    final demo = Conversation((question) async* {
      expect(question, '路由');
      if (++calls == 1) {
        yield '半句';
        throw StateError('断线');
      }
      yield '成功';
    });
    addTearDown(demo.dispose);
    demo.send('路由');
    await pumpEventQueue();
    expect(answer(demo), contains('半句'));
    expect(demo.phase, Phase.failed);
    final id = demo.chat.messages.last.id;
    demo.retry();
    demo.retry();
    await pumpEventQueue();
    expect(calls, 2);
    expect(answer(demo), '成功');
    expect(demo.chat.messages.last.id, id);
    expect(demo.chat.messages, hasLength(3));
  });

  test('停止后旧流的迟到片段不会进入下一轮', () async {
    final old = StreamController<String>();
    final demo = Conversation(
      (q) => q == '新' ? Stream.value('新回答') : old.stream,
    );
    addTearDown(demo.dispose);
    demo.send('旧');
    old.add('收到');
    await pumpEventQueue();
    demo.stop();
    expect(old.hasListener, isFalse);
    expect(answer(demo), contains('已停止'));
    demo.send('新');
    old.add('迟到');
    await old.close();
    await pumpEventQueue();
    expect(answer(demo), '新回答');
    expect(demo.chat.messages, hasLength(5));
  });

  test('没有有效回复或请求同步抛错时都能重试', () async {
    var calls = 0;
    final demo = Conversation((q) {
      if (++calls == 1) throw StateError('请求失败');
      return const Stream.empty();
    });
    addTearDown(demo.dispose);
    demo.send('？');
    await pumpEventQueue();
    expect(demo.canRetry, isTrue);
    demo.retry();
    await pumpEventQueue();
    expect(demo.phase, Phase.failed);
  });

  test('页面销毁会取消订阅', () async {
    final source = StreamController<String>();
    final demo = Conversation((_) => source.stream);
    demo.send('开始');
    await pumpEventQueue();
    expect(source.hasListener, isTrue);
    demo.dispose();
    await pumpEventQueue();
    expect(source.hasListener, isFalse);
    await source.close();
  });

  testWidgets('窄屏操作，模拟断线、恢复、手动发送和停止', (tester) async {
    tester.view.physicalSize = const Size(360, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const DemoApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('模拟断线'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 560));
    await tester.pump(const Duration(milliseconds: 560));
    await tester.pumpAndSettle();
    expect(find.text('重试'), findsOneWidget);
    await tester.tap(find.text('重试'));
    await tester.pump();
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 560));
    }
    await tester.pumpAndSettle();
    expect(
      find.textContaining('photo_manager', findRichText: true),
      findsWidgets,
    );
    await tester.enterText(find.byType(TextField), '路由');
    await tester.tap(find.byTooltip('发送'));
    await tester.pump();
    await tester.tap(find.text('停止'));
    await tester.pumpAndSettle();
    expect(find.text('重试'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });
}
