# 旧 Flutter 项目的依赖还能用吗？

[下载离线检查页](https://github.com/crazycodeboy/awesome-flutter-cn/releases/download/v2026.12.13/flutter-pubcheck.html) · [命令行与源码](../tools/pubcheck/) · [返回目录](../README.md)

接手老项目时，先看项目声明的 Dart 下限，再找停止维护的依赖。把 `pubspec.yaml` 粘贴到下载好的 HTML 里就能检查。无需安装 Flutter。检查过程不上传文件，也不会改项目。

![离线检查页的示例结果，列出四组替代包和一个 SDK 提示](pubcheck.png)

## 在真实项目里试一次

打开下表任一固定提交的 `pubspec.yaml`，点击 GitHub 的 **Raw**，复制全文。清空检查页中的示例，粘贴后点「检查依赖」。下面是用同一套规则读取原文件的结果。

| 项目与文件 | 命中的停用包 | 先检查什么 |
| --- | --- | --- |
| [阿里巴巴 flutter-go](https://github.com/alibaba/flutter-go/blob/a41b2124278e9f17d222ec1cea2ace3042be03f7/pubspec.yaml) | `share`、`package_info` | Dart 下限为 2.1，先评估空安全迁移，再测分享与版本展示 |
| [Taskist](https://github.com/huextrat/Taskist/blob/032d2ed54f196da216d77efcb4f17d9b1c989b08/pubspec.yaml) | `share`、`connectivity` | 两个都在 `dev_dependencies`，设置页和新增清单页仍在使用。[查看两处调用和排查命令](field-notes.md#开发依赖) |
| [Spacex-Go](https://github.com/jesusrp98/spacex-go/blob/e797faead94125b1aee0ee750c9b0be53bac1d0d/pubspec.yaml) | `flutter_markdown` | 找一条带链接和代码块的内容，留好迁移前截图 |

以上结果来自表中固定版本的依赖声明。另核对了 Taskist 的两处源码调用。未运行这些 App，也没有验证替换后能否通过各平台构建。

## 怎么判断 SDK 下限

- `>=2.1.0 <3.0.0` 的下限早于 Dart 2.12，需要先评估空安全迁移。只抬高版本号可能会把问题留给编译器。
- `>=2.12.0 <3.0.0` 是另一个情况。满足空安全条件时，Dart 3 的 pub 对这样的上限有兼容处理。不要只凭 `<3.0.0` 判定项目无法升级。详见 [Dart 3 迁移指南](https://dart.dev/resources/dart-3-migration)。
- 只检查包名和 SDK 下限会漏掉平台最低版本、传递依赖和原生构建配置。即使没有命中，也要在自己的工具链上验证。

## 12 组停用包迁移清单

2026-12-13 逐项核对 pub.dev 的 `isDiscontinued` 和 `replacedBy`。左侧链接可查原包的停用标记，右侧可查替代包的用法和发布记录。替代包可能有不同的 API、最低 SDK 和平台要求。

| 旧包 | pub.dev 建议的替代包 | 迁移后最容易漏掉的测试 |
| --- | --- | --- |
| [battery](https://pub.dev/packages/battery) | [battery_plus](https://pub.dev/packages/battery_plus) | 接通和拔掉电源，观察电量和状态事件 |
| [connectivity](https://pub.dev/packages/connectivity) | [connectivity_plus](https://pub.dev/packages/connectivity_plus) | 多种连接并存、[连上 Wi-Fi 却无法访问服务器](field-notes.md#网络超时) |
| [device_info](https://pub.dev/packages/device_info) | [device_info_plus](https://pub.dev/packages/device_info_plus) | 各平台字段差异、缺失字段的展示 |
| [package_info](https://pub.dev/packages/package_info) | [package_info_plus](https://pub.dev/packages/package_info_plus) | 发布包的版本号和构建号 |
| [share](https://pub.dev/packages/share) | [share_plus](https://pub.dev/packages/share_plus) | 文本、文件、取消分享和平板弹窗位置 |
| [sensors](https://pub.dev/packages/sensors) | [sensors_plus](https://pub.dev/packages/sensors_plus) | 采样间隔、单位、退出页面后停止订阅 |
| [android_alarm_manager](https://pub.dev/packages/android_alarm_manager) | [android_alarm_manager_plus](https://pub.dev/packages/android_alarm_manager_plus) | 后台回调和精确闹钟权限被拒的情况 |
| [firebase_admob](https://pub.dev/packages/firebase_admob) | [google_mobile_ads](https://pub.dev/packages/google_mobile_ads) | 用测试广告单元检查加载、失败和释放 |
| [flutter_markdown](https://pub.dev/packages/flutter_markdown) | [flutter_markdown_plus](https://pub.dev/packages/flutter_markdown_plus) | 代码块、表格、可点击链接的渲染 |
| [moor](https://pub.dev/packages/moor) | [drift](https://pub.dev/packages/drift) | [用旧数据库副本验证升级和读取](field-notes.md#数据库迁移) |
| [moor_generator](https://pub.dev/packages/moor_generator) | [drift_dev](https://pub.dev/packages/drift_dev) | 与运行时一起升级并检查生成文件的差异 |
| [moor_flutter](https://pub.dev/packages/moor_flutter) | [drift_sqflite](https://pub.dev/packages/drift_sqflite) | 沿用 sqflite 后端时检查路径，防止打开空库 |

最后三项建议一起检查。`drift_sqflite` 主要面向从 `moor_flutter` 迁出的项目，新项目请先看 [Drift 的存储方案说明](https://pub.dev/packages/drift_sqflite)。

## 从 share 迁到 share_plus

以 [flutter-go 的旧依赖](https://github.com/alibaba/flutter-go/blob/a41b2124278e9f17d222ec1cea2ace3042be03f7/pubspec.yaml)为起点，单独迁移「分享书摘」这个动作。原工程还需处理空安全与其他旧依赖。先在可构建的分支上保留当前分享效果和锁文件，再搜索 `package:share/share.dart` 和 `Share.share(`，包括自己封装的工具类。

1. 在同一次编辑中把 `pubspec.yaml` 里的 `share` 改为 [share_plus](https://pub.dev/packages/share_plus)，核对所选版本的 Flutter、Dart、Android 和 iOS 构建要求。下面使用 13.3.1 的接口。若旧工具链无法解析，先确定能升级的工具链或选兼容版本，再按对应文档改代码。
2. 运行 `flutter pub get`，检查锁文件。将原来只传一段文本的调用改成下方函数。参数 `button` 取自分享按钮处的 `Builder`，用于计算 iPad 弹窗锚点。`share` 可以传入测试替身。

```dart
import 'package:flutter/widgets.dart';
import 'package:share_plus/share_plus.dart';

Future<ShareResult?> shareQuote(
  BuildContext button,
  String quote, {
  SharePlus? share,
}) async {
  final text = quote.trim();
  if (text.isEmpty || !button.mounted) return null;
  final box = button.findRenderObject();
  if (box is! RenderBox || !box.hasSize || box.size.isEmpty) return null;
  final origin = box.localToGlobal(Offset.zero) & box.size;
  return (share ?? SharePlus.instance).share(
    ShareParams(text: text, sharePositionOrigin: origin),
  );
}
```

3. 分享进行中先禁用重复提交，完成或抛错后再恢复按钮。返回 `null` 说明没有发起请求。`dismissed` 表示取消，`unavailable` 表示拿不到结果。即使返回 `success`，也无法据此确认对方已收到书摘。
4. 分开测试空白文本、带换行和表情的中文书摘、取消、连续点击，以及平板横屏时的弹出位置。升级其他旧包前，单独提交这次改动，便于比较锁文件和回退。

本例在 Flutter 3.50.3 上用测试替身核对了文本、弹窗锚点和取消结果。真实分享面板、设备差异和旧 App 整体升级仍需实机验证。[查找其他历史项目](history.md)

## 从检查到上线

1. 先保存当前代码、锁文件和关键界面截图。在独立分支记录 `flutter --version`，再看 `flutter pub outdated`。重点看当前约束下可升级的版本和调整约束后可解析的版本，参见 [pub outdated](https://dart.dev/tools/pub/cmd/pub-outdated)。
2. 如果依赖解析已经失败，先从第一条约束冲突入手。每次处理一组相关包，查新包的安装说明和更新记录，修改导入与调用处。
3. 在目标工程运行 `flutter pub get`、`flutter analyze`、`flutter test`。检查锁文件差异，在实际支持的平台构建发布包，并逐项执行表中测试。
4. 先拿旧数据副本做升级演练，再验证从旧版本覆盖安装。数据库迁移还要验证备份恢复，单独回退应用代码可能读不了新数据。

发现替代包变更或遗漏？[提交线索](https://github.com/crazycodeboy/awesome-flutter-cn/issues/new)，请给出公开包名、pub.dev 链接和可复现的最小片段。请隐去内部仓库地址与凭据。
