# Flutter 教程选读

[返回中文清单](../README.md) · [布局与滚动](#布局与滚动) · [状态与重建](#状态与重建) · [手势与动画](#手势与动画) · [渲染与性能](#渲染与性能) · [工程实践](#工程实践) · [视频与播客](#视频与播客)

从一个能复现的问题开始。下面选了 23 份图文、3 个视频和 4 期播客。图文和视频为英文，播客单独标注语言。年份帮你判断哪些代码需要改写。

## 列表换序后勾选跑到了另一行

准备一个 Flutter 示例项目，在项目目录执行 `flutter pub add material_ui`。把以下代码放进 `lib/main.dart`，用 `flutter run` 运行。勾选「牛奶」，点击「交换顺序」。购物清单里两样东西交换了位置，勾选现在却在「面包」上。

以下两种写法都用 Flutter 3.50.3 和 material_ui 1.13.0 做了组件测试。

```dart
import 'package:material_ui/material_ui.dart';

void main() => runApp(const MaterialApp(home: ShoppingList()));

class ShoppingList extends StatefulWidget {
  const ShoppingList({super.key});

  @override
  State<ShoppingList> createState() => _ShoppingListState();
}

class _ShoppingListState extends State<ShoppingList> {
  var names = ['牛奶', '面包'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            TextButton(
              onPressed: () => setState(() => names = names.reversed.toList()),
              child: const Text('交换顺序'),
            ),
            for (final name in names) Item(name),
          ],
        ),
      ),
    );
  }
}

class Item extends StatefulWidget {
  const Item(this.name, {super.key});
  final String name;

  @override
  State<Item> createState() => _ItemState();
}

class _ItemState extends State<Item> {
  bool checked = false;

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      title: Text(widget.name),
      value: checked,
      onChanged: (value) => setState(() => checked = value ?? false),
    );
  }
}
```

把 `Item(name)` 换成 `Item(name, key: ValueKey(name))`，热重启，再做一次。**牛奶移到第二行，勾选也跟着移动。**

原因在于，勾选存在每行的 `State` 中。两行都是 `Item`，没有 Key 时，调换顺序后同一位置的元素可以沿用之前的状态。给 `Column` 的直接子项标上稳定的 Key，框架就能按标识找到原来的行。只给里面的 `CheckboxListTile` 加 Key 无法改变外层 `Item` 的匹配。

这里的商品名唯一且固定。实际项目用稳定的商品 ID。再试试把勾选状态放到父组件，按 ID 存储，看看删除再添加商品时会发生什么。

想了解这段代码里的三个角色，读[状态与重建](#状态与重建)。喜欢看演示，可以直接跳到 [Keys 视频](#视频与播客)。

## 布局与滚动

- [用边框观察布局](https://pusher.com/tutorials/flutter-building-layouts/) · Suragch，2019。打开 `debugPaintSizeEnabled`，看看给文字加 `Padding` 后谁的边界变了。原文配有单子组件和多子组件的对照。
- [布局速查表](https://medium.com/flutter-community/flutter-layout-cheat-sheet-5363348d037e) · Tomek Polański，2018。先把两个按钮放进 `Row`，再分别切换主轴和交叉轴对齐方式，用图查结果。
- [ScrollController 与 ScrollNotification](https://medium.com/@diegoveloper/flutter-lets-know-the-scrollcontroller-and-scrollnotification-652b2685a4ac) · Diego Velasquez，2018。做一个回到顶部按钮，再记录滚动结束事件。比较主动改变位置和向上冒泡的通知分别适合什么场景。
- [从计数器读懂第一个页面](https://speakerdeck.com/hjjunior/why-i-chose-flutter) · Helio S. Junior，2018 年演讲。直接看后半段的 `Scaffold`、计数器和布局图。前半段的平台比较反映当时的环境。
- [给同一个商店换一套视觉风格](https://flutter.dev/blog/building-beautiful-flexible-user-interfaces-with-flutter-material-theming-and-official-material) · Michael Thomsen，2018。观察 Shrine 的色彩和排版如何贯穿不同页面。旧版 Material 样式只作设计参考。

## 状态与重建

- [State 的生命周期](https://github.com/ericwindmill/flutter-by-example-www/blob/fad407af3056d83e6a560da382a5669480351ef2/content/lessons/basics/lifecycle_methods.md) · Eric Windmill，Flutter by Example 源稿，2019。对照上例在 `initState`、`didUpdateWidget` 和 `dispose` 打印商品名，判断换序时哪些对象仍然存在。
- [Widget、Element 与 RenderObject](https://medium.com/flutter-community/flutter-what-are-widgets-renderobjects-and-elements-630a57d05208) · Norbert，2018。沿着 `Opacity` 的示例，追踪配置、树上位置和绘制对象分别由谁维护。
- [BuildContext 指向哪里](https://flutteris.com/blog/en/widget-state-context-inheritedwidget) · Didier Boelens，2023 年修订。对照树形图，预测在父、子两个位置读取同一个共享对象会得到什么。
- [InheritedWidget 通知了谁](https://medium.com/@chemamolins/is-flutters-inheritedwidget-a-good-fit-to-hold-app-state-2ec5b33d023e) · Chema Molins，2018。只调整共享数据中的一个字段，观察哪些依赖它的组件重建。依赖查找方法名沿用旧版 SDK。
- [应用被系统回收后恢复现场](https://flutteris.com/blog/en/state_restoration) · Didier Boelens，2023。从计数器读到路由恢复。把「返回上一页」和「系统回收后重建」当作两个测试场景。

## 手势与动画

- [父子组件都想处理点击](https://medium.com/flutter-community/flutter-deep-dive-gestures-c16203b3434f) · Nash，2018。给两层控件分别加监听，区分收到原始指针事件和赢得手势竞争。
- [翻票时的视差](https://fidev.io/tickets-challenge-parallax/) · Marcin Szałek，2019。把 `PageView` 停在两页之间，观察票面与背景的位移差，再尝试反转位移方向。
- [航班搜索动效拆解](https://fidev.io/ui-challenge-flight-search/) · Marcin Szałek，2018。先只做飞机移动，再加路径圆点与卡片展开，比较三个动画的起止时机。
- [Hero 如何跨页移动](https://medium.com/flutter-community/flutter-heroes-and-villains-bringing-balance-to-the-flutterverse-2e900222de41) · Norbert，2018。看同一张封面从列表进入详情时起点和终点如何匹配，重点读 Hero 原理部分。文中的第三方动效包是早期示例。

## 渲染与性能

- [从布局走到绘制](https://medium.com/saugo360/flutters-rendering-engine-a-tutorial-part-1-e9eff68b825d) · AbdulRahman AlHamali，2018。跟着 `RenderBox` 例子，找出尺寸和绘制位置分别在哪一步确定。
- [用时间线拆解慢帧](https://flutter.dev/blog/profiling-flutter-applications-using-the-timeline) · Chinmay Garde，2019。比较连续几帧的工作量，先区分 UI 和光栅化开销。文中的工具界面较早，操作入口见[首页性能分析](../README.md#进阶)。
- [列表滚动时，哪些部分需要重新绘制](https://tl77.hashnode.dev/lesser-known-flutter-widgets-that-save-time) · Trent Linden，2026。对照 `RepaintBoundary` 与 `TickerMode` 的用法，分别测量滚动时的重绘和隐藏页面的动画。
- [大字号、对比度与读屏](https://medium.com/flutter-community/a-deep-dive-into-flutters-accessibility-widgets-eb0ef9455bc) · Muhammed Salih Guler，2019。把上例的系统字体调大，开启读屏，检查每件商品的名称和勾选状态能否听清。

## 工程实践

- [用户名里看不见的字符](https://flutter.institute/handling-unicode-usernames-in-dart-flutter/) · Brian Armstrong，2022。用全角字母和零宽空格做两组测试，比较原始输入、规范化结果和展示文本。原例使用 Flutter 3.3.2。
- [用 Dart 读写 HTML](https://iiro.dev/parsing-html-in-dart/) · Iiro Krankka，2020。准备一段本地 HTML，选中链接、改写属性，再输出修改后的节点。
- [把测试版与正式版装在同一台手机上](https://angeloavv.medium.com/easily-build-flavors-in-flutter-android-and-ios-with-flutter-flavorizr-d48cbf956e4) · Angelo Cassano，2020。列出要分开的应用名称、包名和图标。旧版 Flavorizr 配置仅供对照，运行生成器前先核对当前版本。
- [Android 如何把一条笔记交给 Dart](https://fidev.io/ok-google-flutter/) · Marcin Szałek，2018。只读 Intent 到 `MethodChannel` 的数据流。Google Now 语音操作和 `getFlutterView()` 属于早期接入方式，不适合照抄。
- [用 Dart FFI 接入端侧大模型](https://dev.to/geekyants/building-local-llms-using-dart-ffi-and-llamacpp-beyond-wrapper-packages-f93) · GeekyAnts，2026。追踪会议转写文本从 Dart 进入原生推理库，再流式返回摘要的路径。作者的原型针对 Android arm64。可以对照本仓库的[模拟流式对话](../examples/streaming_chat/)，找出两者各自在什么地方处理输出。

## 视频与播客

**三个列表练习**　视频在 YouTube 播放。旧版控件和插件的写法可能需要调整。

- [给列表项选 Key](https://www.youtube.com/watch?v=Eca-RIpQrvE) · Whatsupcoders，2019，约 16 分钟。做完[购物清单实验](#列表换序后勾选跑到了另一行)后，再试着删除第一项，观察第二项的状态。
- [用 ListView 展示消息](https://www.youtube.com/watch?v=TEIhOnlMudM) · Zaiste Programming，2019，约 13 分钟。Flutter in Practice 第 4 集，用邮件客户端理解列表如何重复生成一行。
- [做一个聊天界面](https://www.youtube.com/watch?v=WwhyaqNtNQY) · Tensor Programming，2018，约 17 分钟。观察输入框、发送动作和消息列表的配合。再把同样的问题放到[断线重试示例](../examples/streaming_chat/)里看。

**四期技术访谈与讨论**　根据公开节目说明选集。播放器可用性取决于地区和平台。

- [It's All Widgets! 第 58 期](https://itsallwidgets.com/podcast/episodes/58/jesse-ezell) · 英语。Jesse Ezell 与 Hillel Coren 的访谈。节目页附有 Flutter Zero、Wanix 与 Plan 9 的延伸资料。
- [Universo Flutter 第 40 期](https://open.spotify.com/episode/3wmvBS7m1r7nWoXaBuxt4D) · 葡萄牙语。关注多语言资源文件 `.arb`，Windows 和工具版本以 Flutter 2.10 时期为背景。
- [Código Flutter 第 71 期](https://open.spotify.com/episode/1jv3wJrtFcG4UsKXSjYWkq) · 西班牙语。Very Good CLI 创建的工程预先做了哪些选择？对照自己的项目目录听。
- [Flutter Dev Podcast 第 46 期](https://flutter-dev-podcast.mave.digital/ep-47) · 俄语。区分 Router 和 Navigator 的职责，再对照[同一条深链的两种写法](selection.md)。

---

部分 Medium 文章的嵌入代码需要同意第三方 Cookie 才会显示。遇到正文转为付费、跳转招生或链接失效，请在[仓库反馈](https://github.com/crazycodeboy/awesome-flutter-cn/issues/new)中注明条目名称。

[返回资源目录](../README.md#目录) · [收藏这份清单](https://github.com/crazycodeboy/awesome-flutter-cn) · [关注 CrazyCodeBoy 的 Flutter 实战更新](https://github.com/crazycodeboy)
