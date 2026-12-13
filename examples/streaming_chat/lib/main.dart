import 'package:material_ui/material_ui.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart';

import 'conversation.dart';

void main() => runApp(const DemoApp());

class DemoApp extends StatelessWidget {
  const DemoApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Flutter 选型问答',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: const Color(0xff006457)),
    home: const ChatPage(),
  );
}

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final demo = Conversation(sampleReply);
  final input = TextEditingController();

  void send() {
    if (input.text.trim().isEmpty || demo.busy) return;
    demo.send(input.text);
    input.clear();
  }

  @override
  void dispose() {
    input.dispose();
    demo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffeef3f3),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ColoredBox(
              color: Colors.white,
              child: Column(
                children: [
                  const ListTile(
                    leading: CircleAvatar(child: Icon(Icons.forum_outlined)),
                    title: Text(
                      'Flutter 选型问答',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('本地模拟 · 无需密钥 · 不调用模型'),
                  ),
                  const Divider(height: 1),
                  ListenableBuilder(
                    listenable: demo,
                    builder: (context, _) => TextButton(
                      onPressed: demo.remainingPages > 0
                          ? demo.loadOlder
                          : null,
                      child: Text(
                        demo.remainingPages > 0 ? '查看更早的对话' : '已加载全部对话',
                      ),
                    ),
                  ),
                  Expanded(
                    child: Chat(
                      chatController: demo.chat,
                      currentUserId: 'me',
                      resolveUser: (id) async => User(id: id),
                      builders: Builders(
                        composerBuilder: (_) => const SizedBox.shrink(),
                      ),
                    ),
                  ),
                  const Divider(height: 1),
                  ListenableBuilder(
                    listenable: demo,
                    builder: (context, _) {
                      final status = switch (demo.phase) {
                        Phase.ready => '本地示例',
                        Phase.receiving => '正在回复…',
                        Phase.stopped => '已停止',
                        Phase.failed => '回复中断',
                      };
                      return Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 12, 12),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Semantics(
                                    liveRegion: true,
                                    child: Text(status),
                                  ),
                                ),
                                if (demo.busy)
                                  TextButton.icon(
                                    onPressed: demo.stop,
                                    icon: const Icon(
                                      Icons.stop_circle_outlined,
                                    ),
                                    label: const Text('停止'),
                                  )
                                else if (demo.canRetry)
                                  TextButton.icon(
                                    onPressed: demo.retry,
                                    icon: const Icon(Icons.refresh),
                                    label: const Text('重试'),
                                  )
                                else
                                  TextButton(
                                    onPressed: () => demo.send(
                                      '相册怎么选？',
                                      simulateFailure: true,
                                    ),
                                    child: const Text('模拟断线'),
                                  ),
                              ],
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: input,
                                    onSubmitted: (_) => send(),
                                    textInputAction: TextInputAction.send,
                                    decoration: const InputDecoration(
                                      hintText: '相册或路由怎么选？',
                                      border: OutlineInputBorder(),
                                      isDense: true,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                IconButton.filled(
                                  onPressed: demo.busy ? null : send,
                                  tooltip: '发送',
                                  icon: const Icon(Icons.arrow_upward),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
