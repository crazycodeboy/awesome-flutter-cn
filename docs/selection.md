# Flutter 选型对照

[中文清单](../README.md) · [17 个专题项目](topics.md) · [应用源码导读](apps.md) · [旧项目迁移](migration.md)

假设要做一个读书 App。用户从外部链接打开一本书，给它换封面，记录阅读进度，再分享书摘。每次只做一个最小实验，记录哪一步需要额外依赖。

| 要做的事 | 可以先从这里开始 | 出现什么需求时再加依赖 |
| --- | --- | --- |
| 从网页打开一本书 | [go_router](#路由和深链) 把书号写进路径 | 想在重命名参数时得到编译提示，比较 auto_route 的生成方案 |
| 换封面 | [系统选择器](#相册和权限) | 需要在自己的页面里分页、筛选和显示最近照片 |
| 编辑昵称 | [Material 表单](#表单和设计系统) | 设计稿大量使用 TDesign，且多个页面要共享组件 |
| 第一屏引导 | [PageView](#引导页和动效) | 需要可点击的页码和多段进场动画 |
| 替换测试数据 | [构造函数注入](#服务注册和状态更新) | 很多独立入口都要获取同一个仓库实例 |
| 完成一本书 | [音效](#音效和后台播放) · [评分](#应用评分) | 需要后台播放和锁屏控制，或交给系统展示评分 |
| 拆分多个 Dart 包 | [pub workspace](#多包仓库) | 需要跨包跑测试或统一管理版本 |

## 路由和深链

同测 `/books/42`。冷启动能打开书，直接刷新仍能定位，应用内从列表进入再返回时能保留原滚动位置。再试一个不存在的书号。只在内存里传整本书的对象，冷启动就可能找不到它。

- [go_router](https://pub.dev/packages/go_router) 可以先声明父路径 `/books`，再声明子路径 `:id`，用 `state.pathParameters['id']` 取书号。列表里调用 `context.push('/books/42')`。需要类型化路由时也有生成方案。
- [auto_route](https://pub.dev/packages/auto_route) 可给详情页标 `@RoutePage()`，给构造参数标 `@PathParam('id')`。以 `BookPage` 生成 `BookRoute` 为例，在书架的子路由下配置 `AutoRoute(page: BookRoute.page, path: ':id')`。父页需有 `AutoRouter` 出口，运行 `dart run build_runner build` 后可用 `context.router.push(BookRoute(id: 42))`。先试路径也可用 `NamedRouteDef`，无需生成代码。

**怎么选。** 对外链接多，先列 URL、重定向和找不到页面时的去处。已有生成流程的团队可以试改一次参数类型，检查调用处报错是否清楚。分别核对应用内返回、系统返回和浏览器后退，外部直接打开时可能没有上一页。

## 相册和权限

**换一张封面**时先用 [image_picker](https://pub.dev/packages/image_picker)。点取消要保留原封面，准备长期保存的文件应复制到应用控制的目录。Android 还要验证选择器在前台时进程被回收后的 `retrieveLostData()` 恢复流程。

**做书封图库**时再试 [photo_manager](https://pub.dev/packages/photo_manager)。先用 `requestPermissionExtend()` 判断权限，用 `getAssetPathList` 找相册，按 `getAssetListPaged(page: 0, size: 40)` 取第一页。只有部分照片获准访问时，显示允许的照片并提供重新选择入口。返回应用后重新读权限，清掉已无权访问的缩略图。

**怎么测。** 组件测试可替换相册数据源。需要点原生权限弹窗时，再看 [Patrol 示例](https://pub.dev/packages/patrol/example)。示例演示位置权限，下面是相册的验收步骤，具体按钮和权限随平台变化。

1. 准备只有两张测试图片的设备，重置该应用的相册授权。先走拒绝路径，应出现解释和返回入口，原封面仍在。
2. 在支持部分授权的系统上只允许一张，断言自建图库只展示这一张。系统选择器可能无需整库权限，切勿把「必须弹权限框」写成通用断言。
3. 从设置撤销权限，返回后重新加载，再试一次全量授权。重跑前恢复设备状态，避免上次授权使测试跳过关键步骤。

## 表单和设计系统

对同一张昵称表单做两个小样。Material 用 `TextFormField` 和 `Form`，另一份用 [tdesign_flutter](https://pub.dev/packages/tdesign_flutter) 的 `TDInput` 配合相同的校验函数。两边共用一条规则，去掉首尾空格后为空时显示「请输入昵称」，保存按钮保持禁用。

| 操作 | 记录什么 |
| --- | --- |
| 输入三个空格，切换焦点 | 错误出现的时机，读屏能否读出错误 |
| 切换深色主题和中英文 | 文字、输入框、按钮是否一起变化，需要多少局部覆盖 |
| 开大字体，弹起键盘 | 报错是否被截断，保存按钮能否触达 |

已有 Material 主题且只需改几种颜色时，先复用主题。多个页面都要重做控件交互时，再评估整套组件库。更多对照见[设计系统专题](topics.md#设计系统和图片)。

## 引导页和动效

`PageView` 和 [smooth_page_indicator](https://pub.dev/packages/smooth_page_indicator) 共用一个 `PageController`。点击圆点时让控制器翻页，滑动时指示器直接读控制器。这样就不需要维护第二份页码。

```dart
Widget dots(PageController pages) => SmoothPageIndicator(
  controller: pages,
  count: 3,
  onDotClicked: pages.jumpToPage,
);
```

用 [flutter_animate](https://pub.dev/packages/flutter_animate) 组合进场效果。下面的片段用 `material_ui`、`smooth_page_indicator` 和 `flutter_animate` 的同名库入口。页面销毁时记得释放 `pages`。

```dart
Widget reveal(BuildContext context, Widget child) {
  if (MediaQuery.disableAnimationsOf(context)) return child;
  return child.animate(delay: 80.ms).fadeIn(duration: 180.ms)
      .slideY(begin: 0.08, end: 0, duration: 180.ms);
}
```

从第一页点第三个圆点，再滑回第二页。开启减少动画后，内容应立即可见。自动化用例可用 `MediaQueryData(disableAnimations: true)` 模拟该设置。

## 服务注册和状态更新

如果仅有一个页面读取书架，把数据源传进构造函数就足够。多个独立入口都需要同一个服务时，可以用 [get_it](https://pub.dev/packages/get_it)。它负责找到对象，界面在数据变化时仍要有自己的通知和订阅方式。

```dart
test('用独立容器替换查书服务', () async {
  final services = GetIt.asNewInstance();
  try {
    services.registerSingleton<String Function(int)>((id) => '测试书目 $id');
    expect(services<String Function(int)>()(42), '测试书目 42');
  } finally {
    await services.reset();
  }
  expect(services.isRegistered<String Function(int)>(), isFalse);
});
```

把这个测试放在 `main()` 内，引入 `flutter_test` 和 `get_it`。业务中可以把示例函数换成自己的仓库接口。每个测试创建独立容器，避免把假数据留给下一条测试。

## 音效和后台播放

- 完成打卡响一声，用 [audioplayers](https://pub.dev/packages/audioplayers)。需要两段声音叠加时试两个播放器，连续触发三次，确认产品希望打断、叠加还是忽略。离开页面后释放不用的播放器。
- 要做有声书，先定义播放、暂停、进度和队列的持有者。用 [audio_service](https://pub.dev/packages/audio_service) 对接系统媒体控件，音频解码与播放仍需播放器。锁屏、拔耳机、被系统打断后恢复都要真机验证。

## 应用评分

在用户完成有意义的任务后，先检查 [in_app_review](https://pub.dev/packages/in_app_review) 的 `isAvailable()`，再决定是否请求 `requestReview()`。系统可能不展示评分框，不能把请求次数计为评分次数。需要一直可点的「去商店评分」时，使用 `openStoreListing()` 并按平台配置商店 ID。分别验证无法打开商店、没有弹窗和正常返回，读书记录都应保存成功。

## 多包仓库

`catalog` 提供书目，`reader` 引用本地书目包。先让 [pub workspace](https://dart.dev/tools/pub/workspaces) 统一解析并共享锁文件，再用 [Melos](https://pub.dev/packages/melos) 给两个包执行相同命令。下面是用于复现的根 `pubspec.yaml`。

```yaml
name: reading_workspace
publish_to: none
environment:
  sdk: ^3.14.0
workspace:
  - packages/catalog
  - packages/reader
dev_dependencies:
  melos: 8.10.2
melos:
  scripts:
    check:
      exec: dart analyze
```

两个目录下各放一个 `pubspec.yaml`，分别填写 `name: catalog` 与 `name: reader`，共同填写 `version: 1.0.0`、`environment: {sdk: ^3.14.0}` 和 `resolution: workspace`。在 reader 中再加 `dependencies: {catalog: ^1.0.0}`。给两包各建一个 `lib` 文件，让 reader 导入 `package:catalog/catalog.dart` 并调用它公开的函数。

```sh
dart pub get
dart pub workspace list
dart run melos run check
```

第一次检查应看到两个包各自的分析结果。把 reader 中的调用改成拼错的函数名再跑，应能定位到 reader。如果只需要共享依赖解析，执行 `dart pub get` 即可。

## 验证范围

2026-12-13 使用 Flutter 3.50.3 和 Dart 3.14.3。用测试工程验证了点击圆点与手动翻页、减少动画、独立服务容器与重置，并在两包工作区跑通 Melos 检查。路由生成、平台授权、音频、系统评分与设计稿适配仍需在目标项目验证。另有可直接运行的[流式对话工程和测试](../examples/streaming_chat/)。
