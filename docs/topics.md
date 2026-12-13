# 17 个 Flutter 项目，按需求选读

[回到中文清单](../README.md) · [常见选型对比](selection.md) · [完整应用导读](apps.md)

下面 5 个专题都给出一个可重复的练习。先用手头的方案完成一次，再按相同数据和操作试新项目。2026-12-13 已核对包页面或源码目录。表中的练习是验收建议，尚未逐项做跨平台实测。

## 设计系统和图片

**练习**　用同一份昵称、头像和保存按钮做一张个人资料卡。切换明暗主题、键盘焦点和大字体，记录需要额外覆盖样式的地方。可以复用[表单的验收步骤](selection.md#表单和设计系统)。

| 项目 | 可以解决什么 | 值得复查的细节 |
| --- | --- | --- |
| [forui](https://pub.dev/packages/forui) | 同一套控件用于触摸和桌面交互 | 用键盘走完整张表，核对焦点顺序、错误状态和弹窗关闭后的焦点 |
| [shadcn_ui](https://pub.dev/packages/shadcn_ui) | 在 Flutter 中实现接近 shadcn/ui 的视觉与组件 | 对照 Web 设计稿检查字号和间距。现有 React 代码需要按 Flutter 组件重写 |
| [mix](https://pub.dev/packages/mix) | 给多种控件复用样式和设计变量 | 与 `ThemeExtension` 各实现一次禁用色、间距和圆角，比较修改一处变量需要动多少文件 |
| [Appainter](https://github.com/zeshuaro/appainter) | 预览和导出 Material 主题 | 从 `lib/home/widgets/export_button.dart` 看 `ThemeData` 的组装。在目标 SDK 编译导出结果，核对颜色、按钮和输入框的默认状态 |
| [flutter_blurhash](https://pub.dev/packages/flutter_blurhash) | 图片加载时先显示接近原图颜色的占位 | 同一列表分别用纯色和预生成的 BlurHash，比较滑动掉帧、解码量与首屏观感。没有预生成值时先提供默认占位 |

## 账号与实时状态

**练习**　用户登录后开始一次 25 分钟阅读计时。锁屏再解锁，检查系统展示和应用内倒计时有没有分叉。

- [passkeys](https://pub.dev/packages/passkeys) 处理通行密钥的客户端交互。先确认后端能发起并校验注册与登录，平台侧也需要完成应用与域名关联。用测试账号演练取消、没有可用凭据和换设备后的恢复。已有登录流程要保留可用的恢复入口。
- [live_activities](https://pub.dev/packages/live_activities) 在 iOS 使用 ActivityKit 和 Widget Extension，核对 App Group 与扩展配置。在 Android 按插件说明准备 RemoteViews 的原生布局与通知配置。将结束时刻作为统一依据，复测手动结束、离线和应用被关闭。两个平台的展示能力有差异。

## 编辑与数据

**练习**　保存一篇带粗体、链接和图片的书摘，离线修改标签，重启后筛选，再恢复联网。分别记录本地存储格式、界面刷新次数和同步策略。

| 项目 | 适用场景 | 先做的小实验 |
| --- | --- | --- |
| [fleather](https://pub.dev/packages/fleather) | 用 Parchment 与 Delta 表达富文本 | 粘贴一段内容，保存再打开。比较 Delta、纯文本与导出的 Markdown 是否保留所需格式，单独处理附件 |
| [objectbox](https://pub.dev/packages/objectbox) | 基于对象的本地读写与查询 | 用同一批书摘对比 Drift 和 sqflite 的筛选与迁移。保留模型文件，用旧数据库副本试升级。ObjectBox Sync 要另行确认使用条件 |
| [signals](https://pub.dev/packages/signals) | 从原始数据和选中标签派生可见书摘 | 与 ValueNotifier 或 Riverpod 实现同一筛选。连续切换标签时统计列表和无关组件的重建次数 |
| [serverpod](https://pub.dev/packages/serverpod) | 让 Dart 服务端和客户端共享生成的接口 | 先写一个按书号读取书摘的端点，生成客户端并接到页面。加一个可空字段后检查旧客户端，再估算数据库、部署和维护成本 |

## 动画与测试

**练习**　从列表点开封面，动画到一半时立刻返回，再点另一张封面。重复五次，用同一组操作定位偶发跳动。

- [heroine](https://pub.dev/packages/heroine) 适合研究跨页面共享元素和弹簧过渡。先用 Flutter `Hero` 做基准，再比较中途返回时的目标位置、裁剪与圆角。
- [motor](https://pub.dev/packages/motor) 适合试验多属性运动。让同一张封面在移动中改变目标，比较固定时长曲线与弹簧在改变方向时的速度。给减少动画设置保留直接到达终态的路径。
- [convenient_test](https://pub.dev/packages/convenient_test) 用操作历史和截图定位哪一步开始出现错误。保存失败前的操作序列和关键帧。若问题发生在系统权限弹窗，另看 [Patrol 的原生交互场景](selection.md#相册和权限)。

## 游戏与跨端源码

**练习**　追踪一次用户输入。找到谁接收事件、谁更新状态、谁负责绘制。只读一个完整过程，再决定是否需要引入整个框架。

- [bonfire](https://pub.dev/packages/bonfire) 在 Flame 之上提供 2D 角色扮演游戏能力。做一个小地图，放一块不可穿越的石头和一扇可以打开的门，验证碰撞、交互范围和镜头跟随。仅需精灵绘制时先对比 [Flame](../README.md#游戏引擎)。
- [RustDesk](https://github.com/rustdesk/rustdesk/tree/573e6a600fc52825eacef7e1e83d78af4635b713/flutter) 从 `lib/main.dart` 读 Flutter 客户端，结合 `lib/models` 和 `pubspec.yaml` 中的 `flutter_rust_bridge` 理解界面与 Rust 核心的分工。仅看 Flutter 子目录无法还原整个工程。
- [Linwood Butterfly](https://github.com/LinwoodDev/Butterfly/tree/bbaba0c046dde465f18d821fa8195434c4053d73/app) 研究手写笔记。对照 `lib/handlers/pen.dart`、`lib/bloc/document_bloc.dart` 和 `lib/renderers/elements/pen.dart` 看一笔从输入到显示的路径，再找撤销时哪些数据需要恢复。

想接着读小一些的应用？从 [Openreads、StoryPad、Table Habit](apps.md) 中选一个，跟完一次保存操作。
