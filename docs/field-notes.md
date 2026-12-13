# CrazyCodeBoy 的 Flutter 实战笔记

[回到中文清单](../README.md) · [离线依赖体检](../tools/pubcheck/) · [在 GitHub 关注 @crazycodeboy](https://github.com/crazycodeboy)

接手一个旧项目，体检工具可以告诉你哪些包停用了。要决定先改哪里，还得找到调用它的那一行代码。这期从两个写错位置的依赖开始。

[01 开发依赖](#开发依赖) · [02 网络超时](#网络超时) · [03 对话重试](#对话重试) · [04 状态管理](#状态管理) · [05 数据库迁移](#数据库迁移)

## 开发依赖

### 两个包都写在 dev_dependencies 里，能直接删吗？

用 [Taskist 的固定版本](https://github.com/huextrat/Taskist/blob/032d2ed54f196da216d77efcb4f17d9b1c989b08/pubspec.yaml#L15-L34)跑一次依赖体检。`share` 和 `connectivity` 都出现在 `dev_dependencies` 下。按分组清理，很容易把它们当成只在开发时使用的工具。

顺着导入找下去，两个包都出现在了用户能操作的页面里。

| 从哪里查 | 找到了什么 | 先验证哪个动作 |
| --- | --- | --- |
| [设置页](https://github.com/huextrat/Taskist/blob/032d2ed54f196da216d77efcb4f17d9b1c989b08/lib/ui/page_settings.dart#L6-L26) | 第 6 行导入 `share`，第 24 行调用 `Share.share` | 点分享、取消、回到页面再点一次 |
| [新增清单页](https://github.com/huextrat/Taskist/blob/032d2ed54f196da216d77efcb4f17d9b1c989b08/lib/ui/page_addlist.dart#L33-L66) | 第 40 行读取连接类型，第 65 行判断无连接，[第 280 行](https://github.com/huextrat/Taskist/blob/032d2ed54f196da216d77efcb4f17d9b1c989b08/lib/ui/page_addlist.dart#L278-L285)还订阅了变化 | 分别试断网、恢复连接、连上 Wi-Fi 但请求超时 |

**换成自己的项目试一次。** 在仓库根目录运行以下命令，查找 Git 已跟踪的业务代码。遇到二次封装，继续搜封装类的调用处。

```sh
git grep -n -E 'package:(share|connectivity)/' -- lib
```

这个版本里，两处调用都要保留。我会先把业务代码直接使用的包归到 `dependencies`，再把两个功能分开迁移。分享入口范围小，可以先验证[文本分享](migration.md#从-share-迁到-share_plus)。网络部分同时涉及首次读取和订阅，要一起核对。

这里核对了固定提交的依赖声明和源码，未构建 Taskist。搜索没有命中时，还要查导出文件、生成代码和其他入口，再决定是否删除。可对照 [Dart 的依赖分类说明](https://dart.dev/tools/pub/dependencies#dev-dependencies)。

[回到依赖体检](../README.md#flutter-依赖体检) · [在 GitHub 关注 @crazycodeboy](https://github.com/crazycodeboy)

## 网络超时

### 手机连着 Wi-Fi，为什么刷新还会失败？

在酒店网关登录前，手机可能已经连上 Wi-Fi，但访问业务接口仍会超时。用连接状态决定要不要清空列表，用户就可能同时丢掉缓存和重试入口。

我会保留上一次成功的内容，用本次请求的结果更新提示。在仓库根目录运行下面的[纯 Dart 示例](../examples/network_retry.dart)，可以用 `Completer` 控制响应先后，整个过程不发网络请求。

```sh
dart run examples/network_retry.dart
```

| 模拟顺序 | 应看到的内容 | 页面提示 |
| --- | --- | --- |
| 首次刷新超时 | 缓存 | 超时，可重试 |
| 重试成功后，第一次响应才到 | 新内容 | 已更新 |
| 连续刷新两次，先发的请求最后返回 | 最新内容 | 已更新 |

第二行用 [Future.timeout](https://api.dart.dev/dart-async/Future/timeout.html)结束等待，原来的请求仍可能完成。第三行用递增的请求序号，只允许最近一次刷新写回页面。试着删掉 `if (mine != _generation) return;` 再运行，第三项检查就能抓到旧内容覆盖新内容的问题。

示例刻意用零时长触发第一次超时。真实项目应按请求场景设置等待时间。迁到 [connectivity_plus](https://pub.dev/packages/connectivity_plus) 时还要处理多个连接类型，保留接口失败和重试路径。

[查看停用包迁移清单](migration.md#12-组停用包迁移清单) · [在 GitHub 关注 @crazycodeboy](https://github.com/crazycodeboy)

## 对话重试

### 回复断在半句，连点两次重试会多出几个气泡？

在[本地流式对话示例](../examples/streaming_chat/)中点击「模拟断线」，等半句回复出现，再点「重试」。旧回复应在原位置重写，提问始终只有一条。

| 中断时 | 重试后 |
| --- | --- |
| ![半条回复和重试入口](../examples/streaming_chat/interrupted.png) | ![原位置展示完整回复](../examples/streaming_chat/recovered.png) |

[Conversation](../examples/streaming_chat/lib/conversation.dart) 把两种编号分开处理。

- `_turn` 标记一轮问答。只有新问题才递增，重试时沿用原回答 ID。
- `_attempt` 标记一次接收。停止或重新订阅后，上一轮回调带来的片段会被忽略。

从仓库根目录进入示例，安装依赖后运行[测试](../examples/streaming_chat/test/conversation_test.dart)。

```sh
cd examples/streaming_chat
flutter pub get
flutter test test/conversation_test.dart --plain-name "断线保留部分内容"
```

测试连续调用两次 `retry()`。回复源共调用两次，分别对应首次发送和一次重试。消息总数保持三条，包含欢迎语、问题、回答。真实服务端仍需自行处理重复请求和计费，客户端复用气泡只能保证这段界面的行为。

[运行 AI 对话示例](../examples/streaming_chat/) · [在 GitHub 关注 @crazycodeboy](https://github.com/crazycodeboy)

## 状态管理

### 聊天页一定要接入全局状态管理吗？

先做一个小实验。打开[聊天页源码](../examples/streaming_chat/lib/main.dart)，搜 `TextEditingController` 和 `ListenableBuilder`。再问三个问题。

| 操作 | 谁关心变化 | 这里的选择 |
| --- | --- | --- |
| 输入一个字 | 当前输入框 | 页面持有输入控制器，退出时释放 |
| 开始接收回复 | 发送入口、停止按钮、消息区 | `Conversation` 持有接收阶段，各控件读取同一份状态 |
| 离开页面 | 订阅与输入框 | 页面销毁时取消订阅并释放控制器 |

把需求改成「聊天页销毁后，其他页面仍能接收这条回复」。如果原页面还在导航栈里，切换页面不一定会触发销毁。要验证这个需求，就要让原页面真正退出并释放资源。此时可以把会话放到两个页面共同的上层，输入框仍留在页面内。再加一项测试，确认两个页面不会各自启动一条回复流。

选库前先明确谁创建、谁监听、谁释放。延伸阅读见[服务注册和状态更新](selection.md#服务注册和状态更新)与 [Flutter 状态分类](https://docs.flutter.dev/data-and-backend/state-mgmt/ephemeral-vs-app)。

[对比状态管理方案](../README.md#状态管理) · [在 GitHub 关注 @crazycodeboy](https://github.com/crazycodeboy)

## 数据库迁移

### 把 moor 换成 drift 后，为什么还要看生成器？

打开[内置体检样本](../tools/pubcheck/fixtures/old.yaml)。运行依赖里有 `moor`，开发依赖里还有 `moor_generator`。只看应用启动时用到的包，会漏掉下一次生成代码时要运行的工具。

1. **保留一份能认出的旧数据。** 用测试库副本记下文件路径、表的记录数和一条带中文的记录。第一次演练只操作副本。
2. **成对检查依赖。** 对照[迁移清单](migration.md#12-组停用包迁移清单)核对 `moor → drift` 和 `moor_generator → drift_dev`。检查导入路径、生成配置、生成文件变化与数据库升级逻辑。
3. **先读再写。** 用新版打开旧库副本，先读出之前记下的那条记录，再写入一条、关闭、重开并查询。若启动成功却一条旧记录都找不到，先查实际打开的数据库路径。

这是迁移验收步骤，体检工具没有打开数据库或执行升级。更多实际项目的声明检查见[三份固定版本样本](migration.md#在真实项目里试一次)。

---

下次升级时可以从[离线体检](../tools/pubcheck/)开始。想继续看选型和迁移案例，到 [@crazycodeboy 的 GitHub 主页](https://github.com/crazycodeboy) 点 **Follow**。

[回到中文清单](../README.md) · [查看选型对照](selection.md) · [运行 AI 对话示例](../examples/streaming_chat/)
