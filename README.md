<p align="center">
  <a href="https://github.com/crazycodeboy/awesome-flutter-cn"><img src="docs/assets/awesome-flutter.png" alt="Awesome Flutter 中文精选" width="620"></a><br>
</p>

<p align="center">
  <picture><img alt="Awesome" src="docs/assets/awesome.svg"></picture>
  <a href="https://github.com/crazycodeboy" title="打开 @crazycodeboy 的 GitHub 主页，点击 Follow 关注我"><picture>
    <source media="(max-width: 350px)" srcset="https://img.shields.io/github/followers/crazycodeboy?label=Follow&amp;style=flat&amp;labelColor=07599E&amp;color=72CFFA">
    <source media="(max-width: 460px)" srcset="https://img.shields.io/github/followers/crazycodeboy?label=Follow&amp;style=flat&amp;logo=github&amp;logoColor=white&amp;labelColor=07599E&amp;color=72CFFA">
    <img alt="Follow @crazycodeboy" src="https://img.shields.io/github/followers/crazycodeboy?label=Follow%20%40crazycodeboy&amp;style=flat&amp;logo=github&amp;logoColor=white&amp;labelColor=07599E&amp;color=72CFFA">
  </picture></a>
  <a href="https://github.com/crazycodeboy/awesome-flutter-cn" title="在仓库顶部点 Star 收藏这份清单"><img alt="Star 收藏中文清单" src="https://img.shields.io/github/stars/crazycodeboy/awesome-flutter-cn?label=%E2%98%85%20Star&amp;style=flat&amp;labelColor=253547&amp;color=FFD258"></a><br>
  <strong>🏆 GitHub Flutter 社区排名</strong><br>
  <sub>🥇&nbsp;Tutorial&ensp;·&ensp;🥇&nbsp;Navigation&ensp;·&ensp;🥇&nbsp;Components</sub><br>
  <sub>2026-12 · 话题内按 Star 排序 · <a href="#社区收录与排名" title="查看 GitHub 话题排名和社区收录">社区收录与排名</a></sub>
</p>

<p align="center">
  <a href="#flutter-依赖体检">依赖体检</a> · <a href="docs/field-notes.md">实战笔记</a> · <a href="docs/selection.md">选型</a> · <a href="docs/apps.md">源码导读</a> · <a href="#目录">目录</a>
</p>

> 🤖 **用 Claude Code / Cursor / Codex 写 Flutter？** 欢迎试用我开源的 **[awesome-mobile-agent-skills](https://github.com/crazycodeboy/awesome-mobile-agent-skills)**（含 `flutter-dep-doctor` 废弃包体检、`audit-dart-perf` 卡顿扫描与双商店提审预检：`npx skills add crazycodeboy/awesome-mobile-agent-skills`）。

## Flutter 依赖体检

**接手旧项目，哪些包要先换？** [下载离线版](https://github.com/crazycodeboy/awesome-flutter-cn/releases/download/v2026.12.13/flutter-pubcheck.html)，用浏览器打开，粘贴 `pubspec.yaml`，检查 12 个已知停用包和 Dart 版本下限。全程离线，无需安装 Flutter。

<details>
<summary><strong>查看示例报告</strong>　4 个停用包 · 1 条 Dart 提示</summary>

以下是[内置示例](tools/pubcheck/fixtures/old.yaml)的检查结果。工具只读依赖声明，实际迁移还要核对代码用法和平台兼容性。

| 停用包 → 替代包 | 先验证什么 |
| --- | --- |
| `connectivity` →<br>`connectivity_plus` | 连上 Wi-Fi 后请求超时，应用能否恢复？ |
| `flutter_markdown` →<br>`flutter_markdown_plus` | 表格显示是否正常？链接能否点击？ |
| `moor` →<br>`drift` | 用旧库副本升级，原有记录能否读出？ |
| `moor_generator` →<br>`drift_dev` | 重新生成代码后，哪些接口发生了变化？ |

示例的 Dart 下限为 2.7，低于 2.12。升级前先评估空安全迁移，单改版本号无法迁移源码。

</details>

[12 组替代方案](docs/migration.md#12-组停用包迁移清单) · [3 个真实项目](docs/migration.md#在真实项目里试一次) · [开发依赖能直接删吗？](docs/field-notes.md#开发依赖) · [工具源码](tools/pubcheck/)

想看新包实测和旧项目迁移案例？到 [@crazycodeboy 的主页](https://github.com/crazycodeboy) 点 **Follow**。在仓库顶部点 **Star** 收藏清单。

## 按需求找资源

| 你想做什么 | 从这里开始 |
| --- | --- |
| 开发 AI 对话 | [运行本地示例](examples/streaming_chat/)（无需密钥） · [断线重试会发两遍吗？](docs/field-notes.md#对话重试) · [接入模型](examples/streaming_chat/#接入真实服务) |
| 两个包都能做，该选哪个 | [路由、相册、动效、音频与测试对照](docs/selection.md) · [17 个专题项目](docs/topics.md) |
| 接手旧项目 | [历史参考 82 项](docs/history.md) · [12 组替代包](docs/migration.md) · [3 个开源项目复现](docs/migration.md#在真实项目里试一次) · [命令行与源码](tools/pubcheck/) |
| 迁移旧版分享功能 | [把 share 换成 share_plus](docs/migration.md#从-share-迁到-share_plus) |
| 第一次写 Flutter | [搭环境和写第一个应用](#教程) · [组件示例](#演示) |
| 列表换序后，勾选跑到了另一行 | [用 Key 解决错位](docs/reading.md#列表换序后勾选跑到了另一行) · [30 项教程选读](docs/reading.md) |
| 给原生 App 加一页 Flutter | [Android 与 iOS 接入步骤、官方示例和验收清单](docs/add-to-app.md) |
| 做预约或排班 | [选日期、排多列日程、写入系统日历](#日历) |
| 给新项目选库 | [导航与深链](#导航) · [状态管理](#状态管理) · [本地数据库](#本地数据库) · [扫码](#扫码器) |
| 看完整项目 | [读书、日记与打卡源码导读](docs/apps.md) · [开源 App](#开源app) · [开源游戏](#开源游戏) · [开发工具](#实用工具) |

# Awesome Flutter 中文精选

<a href="https://flutter.dev/">Flutter</a>是Google出品的一款用于开发高性能、高保真、跨平台App(Android iOS)的SDK。

如果您欣赏本篇内容📖，支持项目可见性，请给👍|⭐|👏

[资源目录](#目录) · [中文专栏](#中文专栏) · [实战课程](#实战课程) · [开发者交流群](#开发者交流群) · [交互动图](#演示)

>[⭐整合ChatGPT与Flutter高级技术，手把手带你从0到1开发一款可运行在多端的聊天机器人App，帮助你抓住机遇，快速具备AI运用能力，成为移动端领域的AI高手👏](https://api.geekailab.com/ss/u?cid=672&aid=5&platform=github)

## 开发者交流群

**欢迎加入：**

>Flutter中国开发者，1群：`860708630`（已满）2群：`187818932`,

<img src="docs/assets/flutter-china-develope-qrcode-0.jpg" width="540" alt="Flutter 中国开发者 QQ 交流群，左侧为 1 群，右侧为 2 群">

## 目录

[Flutter 依赖体检](#flutter-依赖体检) · [旧项目迁移](docs/migration.md) · [CrazyCodeBoy 的 Flutter 实战笔记](docs/field-notes.md) · [AI 对话示例](examples/streaming_chat/)

[教程选读](docs/reading.md)　[布局与滚动](docs/reading.md#布局与滚动) · [状态与重建](docs/reading.md#状态与重建) · [手势与动画](docs/reading.md#手势与动画) · [渲染与性能](docs/reading.md#渲染与性能) · [视频与播客](docs/reading.md#视频与播客)

[选型对照](docs/selection.md) · [专题](docs/topics.md) · [历史参考](docs/history.md) · [文章](#文章) · [中文专栏](#中文专栏) · [实战课程](#实战课程) · [视频](#视频) · [组件](#组件) · [模板](#模板) · [插件](#插件) · [框架](#框架) · [实验性](#实验性) · [引擎](#引擎) · [游戏引擎](#游戏引擎) · [开源 App](#开源app) · [实用工具](#实用工具) · [书籍](#书籍) · [博客](#博客) · [附加](#附加) · [社区](#社区) · [投稿](CONTRIBUTING.md)

> 从旧教程找库？[历史参考](docs/history.md)保留了已归档仓库、旧版 Dart 示例和未声明 SDK 下限的 Planets。主目录也请按目标平台核对版本，先跑示例再接入。

## 文章

### 中文专栏

* [Flutter技术专栏](https://www.devio.org/tags/#Flutter)![ new](docs/assets/ico_new.gif)
* [CrazyCodeBoy 的 Flutter 实战笔记](docs/field-notes.md) - 从真实项目和可运行示例中，学习如何排查依赖、处理重试和验证数据迁移。

### 实战课程

以下是维护者 CrazyCodeBoy 的付费课程。

* [ChatGPT + Flutter快速开发多端聊天机器人App](https://api.geekailab.com/ss/u?cid=672&aid=5&platform=devio) - 整合ChatGPT与Flutter高级技术，手把手带你从0到1开发一款可运行在多端的聊天机器人App，帮助你抓住机遇，快速具备AI运用能力，成为移动端领域的AI高手![new](docs/assets/ico_new.gif)。
* [Flutter高级进阶实战 仿哔哩哔哩APP](https://api.geekailab.com/ss/u?cid=487&aid=3&platform=github) - 一次性深度掌握Flutter高阶技能+商业级复杂项目架构设计与开发方案
* [Flutter 零基础极速入门到进阶实战](https://api.geekailab.com/ss/u?cid=741&aid=3&platform=github) - 从 Dart 基础学起，用 Widget 搭建页面，再用路由串起多个页面。

### 版本更新与技术文章

* [Flutter 3.7更新详解](https://www.imooc.com/article/334835) - 全局文本选择、Impeller 渲染速度、DevTools，为开发者们带来一个更好用的 Flutter 3.7！
* [Flutter 3.3更新详解](https://www.devio.org/2022/11/06/whats-new-in-flutter-3-3/) - 文字处理、性能提升和其他改进和更新，为开发者们带来一个更好用的 Flutter 3.3！
* [Flutter 3更新详解](https://www.geekailab.com/2022/05/22/whats-new-in-flutter-3/) - 深入了解最新版本，包括 macOS 和 Linux 平台的稳定支持、多项性能改进等！
* [一文掌握Flutter 2.10新特性](https://www.imooc.com/article/323459) - Flutter 2.10 包括 Flutter 对 Windows ⽀持的重⼤更新、⼏项重⼤的性能改进、框架中图标和颜⾊的新⽀持以及一些⼯具改进等。
* [Flutter for Windows桌面端稳定版发布](https://www.imooc.com/article/324225) - 它使 Windows 开发者也能享受到移动开发的相同生产力和功能。
* [Flutter 2.8 更新特性一览](https://www.imooc.com/article/322587) - Flutter 2.8正式版重磅发布，还不来看看？
* [Flutter2重磅发布支持Web和桌面应用](https://www.imooc.com/article/315453) - Flutter正式迎来了它的的第二个大版本，增加了对桌面和Web 应用程序的支持。
* [革命性移动端开发框架-Flutter时间简史](https://www.imooc.com/article/281683) - 一文读懂Flutter前世今生。

### 教程

- [给Android开发者的Flutter入门指南](https://www.imooc.com/article/315337) - 一份面向Android开发者的Flutter入门指南。
- [初学者如何高效学习Flutter开发？](https://www.imooc.com/article/312207) - 一份指导初学者快速高效上手Flutter的指南。
- [初学者指南](https://github.com/antz22/ultimate-guide-to-flutter) - Anthony 编写的免费图文教程，涵盖 Dart、Flutter 和 Firebase。部分示例使用旧版依赖。

- [安装 Flutter](https://docs.flutter.dev/install) · [创建第一个应用](https://codelabs.developers.google.com/codelabs/flutter-codelab-first) · [在 Flutter 中使用 Firebase](https://docs.flutter.dev/data-and-backend/firebase)
- [Flutter 官方学习路径](https://docs.flutter.dev/learn) - 按顺序学习 Dart、布局、交互与状态。
- [组件目录](https://docs.flutter.dev/ui/widgets) - 知道想实现什么效果时，按用途查找 Widget。
- [示例与操作指南](https://docs.flutter.dev/reference/learning-resources) - 从一个具体任务找到相关文档和可运行示例。

[Planets 布局教程和 Todo List 示例](docs/history.md#教程与完整应用)已移至历史参考。

### 进阶

列表里的按钮点不到，先看[谁赢了手势竞争](docs/reading.md#手势与动画)。滚动掉帧时，试试[把一帧拆开看](docs/reading.md#渲染与性能)。

- [应用架构](https://docs.flutter.dev/app-architecture) - 理解数据流和职责分界，再选[状态管理](#状态管理)方案。
- [给原生项目接入 Flutter](docs/add-to-app.md) - 从订单列表打开详情页，检查参数、返回和页面复用。
- [使用包和插件](https://docs.flutter.dev/packages-and-plugins/using-packages) - 查依赖版本、导入方式与平台配置。
- [性能分析](https://docs.flutter.dev/perf/ui-performance) - 分辨 UI 线程与光栅线程开销。
- [Dart 异步编程](https://dart.dev/libraries/async/using-streams) - 用 Stream 处理连续事件和错误。
- [Awesome Flutter Tips](https://github.com/erluxman/awesomefluttertips) - erluxman 收集的开发技巧。

## 视频

### CrazyCodeBoy 实战视频

* [ChatGPT + Flutter快速开发多端聊天机器人App](https://api.geekailab.com/ss/u?cid=672&aid=5&platform=devio) - 整合ChatGPT与Flutter高级技术，手把手带你从0到1开发一款可运行在多端的聊天机器人App，帮助你抓住机遇，快速具备AI运用能力，成为移动端领域的AI高手![new](docs/assets/ico_new.gif)。
* [Flutter 零基础极速入门到进阶实战](https://api.geekailab.com/ss/u?cid=741&aid=3&platform=github) - 适合初学者跟着视频练习 Dart、布局和页面导航。

课程示例对应录制时的工具链，升级前请先看[依赖迁移清单](docs/migration.md)。

### 免费技术讲解

[三个短视频](docs/reading.md#视频与播客)分别讲如何展示消息、发送消息和保留每一行的状态。

- [Flutter 官方视频索引](https://docs.flutter.dev/resources/videos) - 按组件、开发技巧和技术主题找演示。
- [Boring Show](https://www.youtube.com/watch?v=CPmN4-i9zC8&list=PLOU2XLYxmsIK0r_D-zWcmJ1plIcDNnRkK) - 与Flutter团队一起探索的视频系列。
- [渲染流水线](https://www.youtube.com/watch?v=UUfXWzp0-DU) - Adam Barth 在 Google TechTalks 讲解布局与绘制原理。另见[从零构建渲染树](https://www.youtube.com/watch?v=VsYbFnucHsU)，后者用 JavaScript 演示。

## 组件

### 演示

<table>
  <tr>
    <td align="center" width="25%"><a href="#日历"><img src="https://i.imgur.com/1Xdsp92.gif" width="200" alt="日历与日程联动"></a></td>
    <td align="center" width="50%"><a href="docs/history.md#教程与完整应用"><img src="https://raw.githubusercontent.com/flschweiger/reply/4fd9c4a114829cf9eb586f253459aa862c2fadd4/gif/reply.gif" width="400" alt="Reply 邮件列表和详情转场"></a></td>
    <td align="center" width="25%"><a href="#动画与交互"><img src="https://cdn.2dimensions.com/1_Start.gif" width="200" alt="The History of Everything 交互时间线"></a></td>
  </tr>
  <tr>
    <td align="center"><a href="#日历">日历联动</a></td>
    <td align="center"><a href="docs/history.md#教程与完整应用">Reply 邮件转场</a></td>
    <td align="center"><a href="#动画与交互">历史时间线</a></td>
  </tr>
</table>

- [Flutter 官方示例](https://github.com/flutter/samples) - 从独立示例了解布局、数据、平台交互与原生项目集成。
- [Flutter示例](https://github.com/nisrulz/flutter-examples) - Nishant Srivastava 编写的简单基础的独立应用程序示例。
- [Flutter目录](https://github.com/X-Wei/flutter_catalog) - X-Wei 展示 Flutter 组件，同时显示源代码。

### UI

- [flutter_chat_ui](https://pub.dev/packages/flutter_chat_ui) - 对话列表和输入框。模型与历史消息由应用接入。[试跑流式回复、停止和重试](examples/streaming_chat/)。
- [smooth_page_indicator](https://pub.dev/packages/smooth_page_indicator) - 给 PageView 加分页提示，滑动和点击共用一个 PageController。[引导页示例](docs/selection.md#引导页和动效)。
- [tdesign_flutter](https://pub.dev/packages/tdesign_flutter) - 腾讯的移动端组件库。用[同一张昵称表单](docs/selection.md#表单和设计系统)和 Material 比较主题、错误提示与本地化。
- [StaggeredGridView](https://github.com/letsar/flutter_staggered_grid_view) - 可变大小瓦片的网格视图，由 Romain Rastel 创建。
- [Tinder Cards](https://github.com/Ivaskuu/tinder_cards) - 类似 Tinder 的卡片滑动效果，由 Ivascu Adrian 创建。
- [Facebook Reactions](https://github.com/duytq94/flutter-fb-reactions-animation) - Facebook 反应小部件，由 Duy Tran 创建。
- [Stepper Touch](https://github.com/Rahiche/stepper_touch) - 漂亮动画的侧面值步进器，由 Raouf Rahiche 创建。
- [Typeahead](https://github.com/AbdulRahmanAlHamali/flutter_typeahead) - 用户输入时显示覆盖建议的小部件，由 Abdul Rahman Al Hamali 创建。
- [Folding Cell](https://github.com/faob-dev/folding_cell) - 折叠小部件，由 Faob 创建。
- [Liquid Pull To Refresh](https://github.com/aagarwal1012/Liquid-Pull-To-Refresh) - 美观和可定制的刷新指示器，由 Ayush Agarwal 创建。
- [Direct Select](https://github.com/LanarsInc/direct-select-flutter) - 全屏模态弹出的选择小部件，由 Ivan Yatsouba 创建。
- [Before After](https://github.com/xsahil03x/before_after) - 美观的滑块，方便展示两张图片之间的差异，由 Sahil Kumar 创建。
- [Scratcher](https://github.com/vintage/scratcher) - 刮刮卡小部件，临时隐藏用户内容，由 Kamil Rykowski 创建。
- [Image Sequence Animator](https://github.com/aliyigitbireroglu/flutter-image-sequence-animator) - 一款简单的小部件，用于动画化一组图片，提供完全自定义控制，作为使用 GIF 文件的替代方案，由 Ali Yigit Bireroglu 创建。
- [Beautiful_Popup](https://github.com/jaweii/Flutter_beautiful_popup) - 美化应用弹出窗口，由 jaweii 创建。
- [Credit Card Form](https://github.com/Origogi/Flutter-Credit-Card-Input-Form) - 动画信用卡输入表单，由 Origogi 创建。
- [Flutter Neumorphic](https://github.com/Idean/Flutter-Neumorphic) - 用于 Flutter 的现成 Neumorphic 套件，支持🕶️暗黑模式。
- [Dough](https://github.com/josiahsrc/dough) - 创建可压缩用户界面的小部件，由 Josiah Saunders 创建。
- [Card Settings](https://github.com/codegrue/card_settings) - 用于构建设置表单的包，由 codegrue 创建。
- [Timelines](https://github.com/chulwoo-park/timelines) - 强大且易于使用的时间轴包，由 Chulwoo Park 创建。
- [Timeline Tile](https://github.com/JHBitencourt/timeline_tile) - 用于构建美观和可自定义时间轴的瓷砖小部件，由 Julio Bitencourt 提供。
- [Rounded Loading Button](https://github.com/chrisedg87/flutter_rounded_loading_button) - 带有加载指示器的按钮，包括成功和错误动画，由 Chris Edgington 创建。
- [PlutoGrid](https://github.com/bosskmk/pluto_grid) - 可以通过键盘控制的 Web 和桌面数据表格，由 bosskmk 创建。

#### 吸顶标题

- [Sticky Infinite List](https://github.com/TatsuUkraine/flutter_sticky_infinite_list) - 带有粘性标题的高度可配置的多向无限列表，由 TatsuUkraine 提供。
- [Sticky Header](https://github.com/letsar/flutter_sticky_header) - 带有粘性头部效果的组件，由 Romain Rastel 提供。
- [Sticky Headers](https://github.com/fluttercommunity/flutter_sticky_headers) - 可配置的带粘粘头部效果的组件，由 Simon Lightfoot 提供。

#### 抽屉

- [Hidden Drawer Menu](https://github.com/RafaelBarbosatec/hidden_drawer_menu) - 漂亮的抽屉模式菜单功能带有透视动画，由 Rafael Almeida Barbosa 提供。
- [Flutter Inner Drawer](https://github.com/Dn-a/flutter_inner_drawer) - 创建内部抽屉（左/右）的简单方法，您可以在其中输入列表菜单，由 Di Natale Antonino 提供。

#### 底栏

- [Fancy Bottom Navigation](https://github.com/tunitowen/fancy_bottom_navigation) - 动画底部导航，由 Tony Owen 提供。
- [Circular Bottom Navigation](https://github.com/benyaminbeyzaei/circular_bottom_navigation) - 漂亮的动画底部导航栏，由 Iman Khoshabi 提供。
- [Bottom Navy Bar](https://github.com/pedromassango/bottom_navy_bar) - 美丽多彩的动画底部导航栏，由 Pedro Massango 提供。
- [Titled Navigation Bar](https://github.com/pedromassango/titled_navigation_bar) - 动画底部导航栏，可在图标和标题之间切换，由 Pedro Massango 提供。

#### 底部表单
- [Rubber Bottom Sheet](https://github.com/mcrovero/rubber) - 弹性材料设计的底部表单，由 Mattia Crovero 提供。
- [Modal Bottom Sheet](https://github.com/jamesblasco/modal_bottom_sheet) - 带材料设计，Cupertino iOS 13或自定义外观的模态底部表单，由 Jaime Blasco 提供。
- [Google Nav Bar](https://github.com/sooxt98/google_nav_bar) - 一款现代化的 Google 风格导航栏，由 Sooxt98 创建。

#### 滑块
- [Flutter Xlider](https://github.com/Ali-Azmoud/flutter_xlider) - 具有 RTL 支持的水平和垂直材料设计滑块和范围滑块，由 Ali-Azmoud 提供。

#### UI 助手

- [可重新排序](https://github.com/hanshengchiu/reorderables) - 通过拖放实现表格、行、列、Wrap(Grid)和 SliverList 元素的重新排序，由 Hansheng Chiu 开发。
- [无限列表视图](https://github.com/fluttercommunity/flutter_infinite_listview) - 可在两个方向上进行无限滚动的列表视图，由 Simon Lightfoot 开发。
- [离线](https://github.com/jogboms/flutter_offline) - 用于处理离线/在线连接的整洁工具，由 Jeremiah Ogbomo 开发。
- [滚动到索引](https://github.com/quire-io/scroll-to-index) - 为 SliverList/ListView 滚动到指定索引的子元素，由 Jerry Chen 开发。
- [可见区域通知列表](https://github.com/rvamsikrishna/inview_notifier_list) - 当小部件在提供的区域内可见时，通知的列表视图，由 Vamsi Krishna 开发。
- [展示视图](https://github.com/SimformSolutionsPvtLtd/showcaseview) - 在 iOS 和 Android 上展示应用程序功能的方式，由 Simform 开发。

#### Material 设计

- [Slidable](https://github.com/letsar/flutter_slidable) - 带有左右滑动操作的可滑动列表项组件，由 Romain Rastel 提供。

#### Cupertino 设计

- [Peek & Pop](https://github.com/aliyigitbireroglu/flutter-peek-and-pop) - 基于 iOS 功能的 Peek＆Pop 实现，由 Ali Yigit Bireroglu 提供。

#### 效果

- [磨砂玻璃效果](https://api.flutter.dev/flutter/widgets/BackdropFilter-class.html) - 用 BackdropFilter 和裁剪区域控制背景模糊的范围。
- [视差效果](https://github.com/roughike/page-transformer) - 由 Iiro Krankka 创建的 ViewPager。
- [闪光效果](https://github.com/hnvn/flutter_shimmer) - 在内容加载时显示闪光效果，由 HungHD 创建。
- [波浪效果](https://github.com/glorylab/wave) - 显示带有自定义颜色、持续时间、浮动和模糊效果的波浪效果，由 RockerFlower 创建。
- [液体滑动](https://github.com/iamSahdeep/liquid_swipe_flutter) - 使用液体滑动切换堆叠的容器，由 Sahdeep Singh 创建。
- [图片滤镜](https://github.com/skkallayath/photofilters) - 对图像应用滤镜，由 Sharafudheen KK 创建。
- [闪耀效果](https://github.com/JonathanMonga/flutter_shine.dart) - 通过动态光源位置创建漂亮的阴影效果，由 Jonathan Monga 创建。
- [Clay Containers](https://github.com/MichaelCharles/clay_containers) - 用于创建自定义设计的 Neumorphic 小部件基础，由 Michael Charles 创建。

#### 日历

- [table_calendar](https://pub.dev/packages/table_calendar) - 选单个日期或日期范围，适合签到、打卡和月历标记。
- [infinite_calendar_view](https://pub.dev/packages/infinite_calendar_view) - 按天、周或多列展示排班，支持拖放和缩放。来自 [pickywawa 的投稿](https://github.com/pickywawa/infinite_calendar_view)。
- [sliver_calendar](https://pub.dev/packages/sliver_calendar) - David Bennett 的可滚动日历，适合嵌入滚动布局。
- [flutter_calendar_carousel](https://pub.dev/packages/flutter_calendar_carousel) - 按月切换日历，支持标记事件。
- [time_planner](https://github.com/Jamalianpour/time_planner) - Mohammad Jamalianpour 的时间规划表。

如果要把事件写入用户手机的系统日历，参见[设备插件](#设备)中的 `device_calendar`。

#### 登录

- [登录动画](https://github.com/GeekyAnts/flutter-login-home-animation) - 由 Ruchika Gupta 制作的从登录到主页的平滑动画。
- [Flutter登录](https://github.com/NearHuscarl/flutter_login) - 具有平滑动画效果的登录小部件，从开始到结束都很流畅，由 NearHuscarl 制作。

#### 服务端驱动界面

- [动态小部件](https://github.com/dengyin2000/dynamic_widget) - 使用 JSON 构建动态用户界面，JSON 格式与 Flutter 小部件代码非常相似，由 Denny Deng 制作。

### 图片

- [轮播滑块](https://github.com/serenader2014/flutter_carousel_slider) - 由 serenader 制作的轮播滑块小部件，支持无限滚动和自定义子部件。
- [照片查看](https://github.com/bluefireteam/photo_view) - 可缩放的图片查看器，带有加载占位符，由 Renan C. Araújo 制作。
- [SVG](https://github.com/dnfield/flutter_svg) - SVG 解析、渲染和小部件库，由 Dan Field 制作。
- [图片裁剪](https://github.com/hnvn/flutter_image_cropper) - 支持比例、旋转和缩放的图片裁剪，由 HungHD 制作。
- [缓存网络图片](https://github.com/Baseflow/flutter_cached_network_image) - 显示来自互联网的图片并将它们保存在缓存目录中。
- [Lottie](https://github.com/xvrh/lottie-flutter) - 使用 airbnb 流行的 After Effects 动画库，由 xvrh 制作。
- [位图](https://github.com/bluefireteam/bitmap) - 使用 Dart FFI 进行位图操作（如对比度和曝光），由 Renan C. Araújo 制作。
- [裁剪](https://github.com/olutter/crop) - 在 Android、iOS、Web 和桌面上裁剪任何小部件/图片，由 Mahdi K. Fard 制作。

#### 图片选择器

- [photo_manager](https://pub.dev/packages/photo_manager) - 定制相册、分页加载缩略图。[和 image_picker 对比](docs/selection.md#相册和权限)，重点检查部分授权。
- [image_picker](https://pub.dev/packages/image_picker) - 从系统相册选图或用相机拍摄，注意权限与取消操作。[换头像要读整个相册吗？](docs/selection.md#相册和权限)
- [微信资产选择器](https://github.com/fluttercandies/flutter_wechat_assets_picker) - 微信风格的资产选择器，支持多个资产，由 Alex Li 制作。

### 地图

- [google_maps_flutter](https://pub.dev/packages/google_maps_flutter) - 在 Flutter 应用中嵌入 Google 地图。
- [flutter_map](https://pub.dev/packages/flutter_map) - 基于瓦片的地图组件，接入前核对地图服务的许可和用量限制。
- [GeoCoder](https://github.com/aloisdeniel/flutter_geocoder) - 提供正向和反向地理编码库，由 Aloïs Deniel 提供。

### 图表

- [蜡烛图](https://github.com/trentpiercy/flutter-candlesticks) - OHLC 和交易量图表，由 Trent Piercy 制作。
- [FL Chart](https://github.com/imaNNeo/fl_chart) - 在 Flutter 中绘制出色的图表，由 Iman Khoshabi 制作。
- [贝塞尔图表](https://github.com/aeyrium/bezier-chart) - Flutter 中美观的贝塞尔线图小部件，具有高度交互和可配置性，由 Diego Velasquez 制作。
- [Graphic](https://github.com/entronad/graphic) - 基于图形语法的数据可视化库，由 LIN Chen 制作。

### 导航

- [auto_route](https://pub.dev/packages/auto_route) - 从页面定义生成类型化路由。对比 [go_router 与 auto_route](docs/selection.md#路由和深链) 如何从链接打开书籍详情。
- [Navigator 与路由](https://docs.flutter.dev/ui/navigation) - 少量页面的入栈、返回和结果传递，先看内置导航。
- [go_router](https://pub.dev/packages/go_router) - 需要深链、网页地址同步或嵌套导航时，可用 URL 描述页面状态。
- [Fluro](https://github.com/lukepighetti/fluro) - 带通配符、查询参数和转场的路由方案。

### 身份验证

- [local_auth](https://pub.dev/packages/local_auth) - 调用设备支持的生物识别或系统凭据验证。
- [google_sign_in](https://pub.dev/packages/google_sign_in) - 接入 Google 登录，按平台配置客户端。
- [firebase_auth](https://pub.dev/packages/firebase_auth) - 用 Firebase 管理登录流程和身份状态。
- [OAuth](https://github.com/hitherejoe/FlutterOAuth) - Buffer, Strava, Unsplash, Github 登录验证，由 Joe Birch 提供。
- [SimpleAuth](https://github.com/Clancey/simple_auth) - Azure Active Directory, Amazon, Dropbox, Facebook, Github, Google, Instagram, Linked In, Microsoft Live Connect, Github 的登录验证，由 James Clancey 提供。
- [Flutter AppAuth](https://github.com/MaikuB/flutter_appauth) - 提供围绕 AppAuth iOS 和 Android SDK 的包装的插件，由 Michael Bui 提供。

### 文字和富文本

- [flutter_markdown_plus](https://pub.dev/packages/flutter_markdown_plus) - 在 Flutter 中渲染 Markdown。旧包 `flutter_markdown` 已停用，见[迁移清单](docs/migration.md)。
- [Zefyr](https://github.com/memspace/zefyr) - 由 Memspace 制作的柔和且温和的富文本编辑器。
- [AutoSizeText](https://github.com/simc/auto_size_text) - 自动调整文本大小，使其完美适应边界，由 Simon Leier 制作。
- [Parsed Text](https://github.com/fayeed/flutter_parsed_text) - 基于内容识别的交互式文本，还支持正则表达式，由 Fayeed Pawaskar 制作。
- [TeX](https://github.com/Shahxad-Akram/flutter_tex) - 使用完整的 HTML 和 JavaScript 支持来渲染数学方程式，由 Shahzad Akram 制作。
- [Code Field](https://github.com/BertrandBev/code_field) - 可定制的代码字段小部件，支持语法高亮，由 Bertrand Bevillard 制作。

### 表单

- [Form Builder](https://github.com/flutter-form-builder-ecosystem/flutter_form_builder) - 简化构建表单、验证字段、对变化做出反应和收集最终用户输入的框架，由 Danvick Miller 制作。
- [Reactive Forms](https://github.com/joanpablo/reactive_forms) - 基于模型驱动的方法处理表单输入和验证，受到 Angular 的 Reactive Forms 的启发。

### 分析

- [firebase_analytics](https://pub.dev/packages/firebase_analytics) - 接入 Firebase Analytics，采集应用事件。

### 国际化

- [attranslate](https://github.com/fkirc/attranslate) - 通过 fkirc 制作的自动化翻译 ARB 或 JSON 文件工具。

### 样式

- [Pigment](https://github.com/bregydoc/pigment) - 在 Flutter 中使用颜色的简单但实用的包。

### 媒体

#### 音频

- [audioplayers](https://pub.dev/packages/audioplayers) - 播放多段短音效，适合按钮反馈与游戏提示音。[后台控制的分工](docs/selection.md#音效和后台播放)。
- [Flutter Sound](https://github.com/Canardoux/flutter_sound) - 一手掌握的 Flutter 音频录制和播放器，由 dooboolab 制作。
- [audio_service](https://pub.dev/packages/audio_service) - Ryan Heise 的后台音频服务，支持系统媒体控制。

#### 视频播放与采集

- [video_player](https://pub.dev/packages/video_player) - Flutter 团队维护的视频播放器，使用前请核对平台与格式支持。
- [WebRTC](https://github.com/flutter-webrtc/flutter-webrtc) - 实时音视频通信。
- [Chewie](https://github.com/fluttercommunity/chewie) - 提供对视频播放的低级访问，由 Brian Egan 制作。
- [Video Trimmer](https://github.com/sbis04/video_trimmer) - 可视化和修剪视频，由 Souvik Biswas 制作。
- [CamerAwesome](https://github.com/Apparence-io/CamerAwesome) - 社区相机插件改版，由 Apparence.io studio 制作。

#### 语音

旧版 [Speech Recognition](docs/history.md#分析与媒体) 已归档，保留语音识别的交互示例。

### 云存储和偏好设置

- [firebase_storage](https://pub.dev/packages/firebase_storage) - 用 Firebase 上传、下载和管理文件。
- [Secure Storage](https://github.com/juliansteenbakker/flutter_secure_storage) - 提供钥匙串和密钥库存储，由 German Saprykin 提供。

#### 首选项

- [shared_preferences](https://pub.dev/packages/shared_preferences) - 记录主题等简单偏好，重要业务数据请使用适当的持久化方案。
- [Streaming Shared Preferences](https://github.com/roughike/streaming_shared_preferences) - 监听偏好设置的变化。

### 广告与应用内购买

- [google_mobile_ads](https://pub.dev/packages/google_mobile_ads) - Google 移动广告插件。旧项目中的 `firebase_admob` 已停用。
- [in_app_purchase](https://pub.dev/packages/in_app_purchase) - Flutter 团队维护的应用内购买插件。
- [flutter_inapp_purchase](https://pub.dev/packages/flutter_inapp_purchase) - 另一套应用内购买接口，切换前核对平台支持与商品流程。
- [Admob Flutter](https://github.com/kmcgill88/admob_flutter) - 使用原生平台视图显示横幅广告的 Admob 插件，由 Youssef Kababe 和 Kevin McGill 制作。
- [Facebook Audience Network](https://github.com/dreamsoftin/facebook_audience_network) - 显示横幅广告、插页式广告、流式视频广告、激励视频广告和原生广告的 Facebook Audience Network 广告插件，由 Dreamsoft Innovations 制作。
- [Square In-App Payments SDK](https://github.com/square/in-app-payments-flutter-plugin) - 在应用中嵌入卡片输入表单以生成顾客提供的卡片信息或数字钱包的 Nonce，以进行支付，由 Square 制作。

## 模板
- [电影详情](https://github.com/roughike/movie-details-ui) - 由 Iiro Krankka 制作的电影详情页面。
- [Mates](https://github.com/CodemateLtd/FlutterMates) - 如何从 randomuser.me API 加载个人资料和一个漂亮的个人资料详情页面，由 Iiro Krankka 制作。
- [TodoMVC](https://github.com/brianegan/flutter_architecture_samples) - 包含不同风格（Vanilla、Redux、built_redux）的 TODO 应用程序，由 Brian Egan 制作。
- [餐厅菜单](https://github.com/braulio94/menu_flutter) - 餐厅菜单，由 Braulio Cassule 制作。
- [UI 挑战](https://github.com/tomialagbe/flutter_ui_challenges) - 个人资料、旅行、美食应用，由 Tomi Alagbe 制作。
- [音乐播放器](https://github.com/thosakwe/flutter_music_player) - 音乐播放器组件，由 Tobe O 制作。
- [仪表盘](https://github.com/Ivaskuu/dashboard) - 仪表盘和商店项目，由 Ivascu Adrian 制作。
- [Todo](https://github.com/MarcL01/FlutterTodo) - 来自 Dribble 的 TODO 模板，由 Marc L 制作。
- [卡片滑动动画](https://github.com/geekruchika/FlutterCardSwipe) - 卡片滑动模板，由 Ruchika Gupta 制作。
- [UI 工具包](https://github.com/iampawan/Flutter-UI-Kit) - 一套有用的 UI 工具包，由 Pawan Kumar 制作。
- [图书](https://github.com/putraxor/flutter-book-app) - 由 Ardiansyah Putra 制作的书架应用。
- [Liquid Pay 支付应用](https://github.com/longhoang2984/flutter_payment_app_ui) - 由 Long Hoang 制作的 Liquid Pay 应用概念。
- [Feather](https://github.com/jhomlala/feather) - 美观的天气应用程序，包含 RxDart、Dio、BLoC、i18n、单元测试和小部件测试，由 Jakub Homlala 制作。
- [Flutter 示例](https://github.com/diegoveloper/flutter-samples) - 一系列优秀的 Flutter 示例，由 Diego Velásquez 制作。
- [ActingWeb First_App](https://github.com/gregertw/actingweb_firstapp) - 初学者应用程序，包含用于团队开发的生产级应用程序的基本元素，由 Greger Wedel 制作。
- [智能洗衣机](https://github.com/pawlik92/flutter_whirlpool) - 由 Tomasz Pawlikowski 制作的智能洗衣机 UI 挑战应用，采用 Box2D 物理引擎。

### 客户端

- [GitTouch](https://github.com/pd4d10/git-touch) - GitHub，GitLab，Bitbucket 和 Gitea 的开源移动客户端，由 Rongjian Zhang 提供。

### 机器学习

- [google_mlkit_text_recognition](https://pub.dev/packages/google_mlkit_text_recognition) - 识别图片中的文字，使用前核对平台和语言模型。
- [m2cgen](https://github.com/BayesWitnesses/m2cgen) - CLI 工具可将 ML 模型转换为本地 Dart 代码，由 BayesWitnesses。

### 视觉识别

- [ML Vision Camera Stream](https://github.com/rushio-consulting/flutter_camera_ml_vision) - 由 Aumard Jimmy 和 Santetis 制作的 ML Vision 相机流应用，可进行 QR 码、人脸等识别。

#### Augmented Reality

- [ARKit Plugin](https://github.com/olexale/arkit_flutter_plugin) - ARKit 包装器-苹果的 iOS 增强现实平台，由 Olexandr Leuschenko。
- [ARCore Plugin](https://github.com/giandifra/arcore_flutter_plugin) - 使用 ARCore 平台增强现实，由 Gian Marco Di Francesco。

## 插件

- [pub.dev](https://pub.dev/packages?q=sdk%3Aflutter) - 按 Flutter SDK 筛选包，查看目标平台和版本。
- [Flutter 官方包仓库](https://github.com/flutter/packages/tree/main/packages) - 查看插件源码、示例和平台实现。

### 设备

- [webview_flutter](https://pub.dev/packages/webview_flutter) - 在 Android、iOS 和 macOS 嵌入 WebView。旧插件迁移前先检查控制器和页面回调。
- [Location](https://github.com/Lyokone/flutterlocation) - 位置服务，提供位置，以及连续位置的回调，由 Lyokone 提供。
- [battery_plus](https://pub.dev/packages/battery_plus) - 检查设备电量和充电状态。旧包 `battery` 已停用。
- [connectivity_plus](https://pub.dev/packages/connectivity_plus) - 监听连接类型的变化，网络请求仍需处理超时和失败。[连上 Wi-Fi，为什么还会超时？](docs/field-notes.md#网络超时) 用纯 Dart 模拟迟到的响应。
- [Local Notifications](https://github.com/MaikuB/flutter_local_notifications) - 用于显示本地通知的插件，由 Michael Bui 提供。
- [device_calendar](https://pub.dev/packages/device_calendar) - 访问设备系统日历，读取或写入事件前先处理权限。
- [UDID](https://github.com/GigaDroid/flutter_udid) - Leon Kukuk 的设备标识插件，使用前核对平台限制。
- [Downloader](https://github.com/hnvn/flutter_downloader) - 下载器，创建和管理下载任务，由 HungHD 提供。
- [url_launcher](https://pub.dev/packages/url_launcher) - 交给系统打开网址、邮件或电话号码。
- [flutter_inappwebview](https://pub.dev/packages/flutter_inappwebview) - Lorenzo Pichilli 的应用内网页浏览方案。
- [file_picker](https://pub.dev/packages/file_picker) - 用系统文件选择器打开文件，检查平台和文件类型支持。
- [VPN](https://github.com/X-dea/Flutter_VPN) - 访问 VPN 服务，由 Jason C.H。
- [geolocator](https://pub.dev/packages/geolocator) - 查询定位服务状态、申请权限、读取设备位置。
- [Permission Handler](https://github.com/baseflow/flutter-permission-handler) - Flutter 权限插件，提供跨平台（iOS，Android）API 来请求和检查权限，由 Baseflow。

### 扫码器

- [mobile_scanner](https://pub.dev/packages/mobile_scanner) - 通过相机识别条码和二维码，注意重复回调和相机生命周期。
- [QR Code Reader](https://github.com/bcko/flutter_qrcode_reader) - QR 扫描插件，由 Matheus Villela 提供。
- [Fast QR Reader View](https://github.com/facundomedica/fast_qr_reader_view) - 快速的 QR 扫码插件，由 Facundo Medica 提供。

### 蓝牙 / NFC / 信号灯

- [Blue](https://github.com/pauldemarco/flutter_blue) - FlutterBlue 是 Flutter 的蓝牙插件，由 Paul DeMarco 提供。
- [NFC Reader](https://github.com/dotintent/flutter-nfc-reader) - NFC 读取器，由 Matteo Crippa。
- [Beacon broadcast](https://github.com/pszklarska/beacon_broadcast) - 将手机变成信标的库，由 Paulina Szklarska。
- [Reactive Ble](https://github.com/PhilipsHue/flutter_reactive_ble) - 处理多个设备的 BLE 操作，由 Philips Hue。
- [NFC Manager](https://github.com/okadan/flutter-nfc-manager) - 适用于 iOS 和 Android 的通用 NFC 插件，由 Naoki Okada。

### 本地数据库

- [Sqflite](https://github.com/tekartik/sqflite) - SQLite Flutter 插件，由 Alexandre Roux 开发。
- [drift](https://pub.dev/packages/drift) - Simon Binder 的类型安全、响应式持久化方案。[从 `moor` 迁移时，为什么还要检查生成器？](docs/field-notes.md#数据库迁移) 后端和存储路径见[迁移清单](docs/migration.md)。

### 服务

- [in_app_review](https://pub.dev/packages/in_app_review) - 在合适的时机请求系统评分。系统可能不弹窗，设置页的长期入口可用商店链接。[验收方法](docs/selection.md#应用评分)。
- [OneSignal](https://github.com/OneSignal/OneSignal-Flutter-SDK) - 推送通知服务，由 OneSignal 开发。

## 框架

### 状态管理

先区分状态的生命周期。只在单个组件里切换按钮时，可以从 `setState` 开始。跨页面共享数据时，再考虑如何注入依赖、追踪变化与编写测试。

[什么时候需要共享状态？](docs/field-notes.md#状态管理) 用聊天页的输入框、停止按钮和消息列表，判断哪些状态该留在页面内。

- [BLoC](https://pub.dev/packages/flutter_bloc) - 通过 Cubit 或 Bloc 管理变化，让界面订阅状态。作者 Felix Angelov。
- [MobX](https://github.com/mobxjs/mobx.dart) - 使用透明功能响应式编程（TFRP）来增强应用程序中的状态管理。从 Js/React 领域移植的 MobX。
- [Provider](https://pub.dev/packages/provider) - 通过组件树提供和消费对象，适合已有 ChangeNotifier 的项目。作者 Remi Rousselet。
- [Riverpod](https://pub.dev/packages/flutter_riverpod) - 用 Provider 表达依赖关系，处理异步数据和缓存。作者 Remi Rousselet。
- [GetX](https://pub.dev/packages/get) - 提供状态管理、依赖注入和导航，按需选用。作者 Jonny Borges。
- [Binder](https://github.com/letsar/binder) - 一种轻量而强大的将应用程序状态与业务逻辑绑定的方式，由 Romain Rastel 开发。

### Redux / ELM / 依赖注入

- [get_it](https://pub.dev/packages/get_it) - 按类型查找服务实例。看[如何在测试中替换服务](docs/selection.md#服务注册和状态更新)，页面刷新另选状态方案。
- [Redux.dart](https://github.com/fluttercommunity/redux.dart) - Redux 在 Dart 中的移植版本，包括一系列的中间件、Flutter 集成和时间旅行开发工具，由 John Ryan 和 Brian Egan 开发。
- [Redux](https://github.com/brianegan/flutter_redux) - 与 redux.dart 配合使用的工具，可以轻松使用 Redux Store 构建 Widgets。
- [Async Redux](https://pub.dev/packages/async_redux) - 无需样板代码的 Redux。支持同步和异步的 reducer，由 Marcelo Glasberg 开发。

### Widgets

- [Hooks](https://github.com/rrousselGit/flutter_hooks) - 小部件之间的高级代码共享，由 Remi Rousselet。

### 数据

- [Graphql](https://github.com/zino-hofmann/graphql-flutter) - GraphQL 规范的实现，由 Zino App B.V. 开发。
- [GeoFlutterFire](https://github.com/DarshanGowda0/GeoFlutterFire) - Flutter 的 GeoFirestore 实现，由 Darshan Gowda 开发。
- [Ferry](https://github.com/gql-dart/ferry) - 强大且可扩展的 GraphQL 客户端，由 Sat Mandir Khalsa 开发。

### 后端

- [NETCoreSync](https://github.com/aldycool/NETCoreSync) - 面向多个客户端的集中式数据库同步框架，基于 Moor 库，由 Aldy J 开发。
- [Parse for Flutter](https://github.com/parse-community/Parse-SDK-Flutter/tree/master/packages/flutter) - 开源的后端框架，由 ParsePlatform 开发。

### 动画

- [flutter_animate](https://pub.dev/packages/flutter_animate) - 组合淡入、位移和延迟。[减少动效](docs/selection.md#引导页和动效)时直接显示最终状态。
- [Sequence Animation](https://github.com/Norbert515/flutter_sequence_animation) - 由 Norbert Kozsir 开发的复合交错动画。
- [SpinKit](https://github.com/jogboms/flutter_spinkit) - 由 Jeremiah Ogbomo 开发的动画加载指示器。
- [Villains](https://github.com/Norbert515/flutter_villains) - 由 Norbert Kozsir 开发的页面过渡动画。
- [AnimatedTextKit](https://github.com/aagarwal1012/Animated-Text-Kit) - 由 Ayush Agarwal 开发的一组酷炫文本动画。
- [Drawing Animation](https://github.com/haucky/drawing_animation) - 基于 SVG 路径数据创建绘制线条动画，由 Carl Hauck 开发。
- [Simple Animations](https://github.com/felixblaschke/simple_animations) - 由 Felix Blaschke 开发，轻松创建令人赞叹的自定义动画。
- [Staggered Animations](https://github.com/The-ring-io/flutter_staggered_animations) - 由 mobiten 开发，轻松为您的 ListView、GridView、Column 和 Row 添加交错动画。
- [Animate Do](https://pub.dev/packages/animate_do) - 受 Animate.css 启发的动画包，由 Fernando Herrera 开发。
- [Funvas](https://github.com/creativecreatorormaybenot/funvas) - 由 creativecreatorormaybenot 开发，创建有趣的基于时间的画布动画。

### Web

- [响应式框架](https://github.com/Codelessly/ResponsiveFramework) - 自动适应不同屏幕尺寸的用户界面。简化响应式设计，由 Codelessly 开发。

## 实验性

本节包含采用实验性或非常规性方法的库。

- [styled_widget](https://github.com/ReinBentdal/styled_widget) - 通过使用方法定义小部件来简化小部件树结构，由 Rein Gundersen Bentdal。

## 引擎

### 渲染

- [Graphx](https://github.com/roipeker/graphx) - 受 Flash 启发，使绘图和动画变得极其简单，由 Roi Peker 开发。

### 游戏引擎

[用 Bonfire 做一个有碰撞和交互的场景](docs/topics.md#游戏与跨端源码)。

- [Flame](https://github.com/flame-engine/flame) - 极简主义的游戏引擎，由 Luan Nico 提供。
- [SpriteWidget](https://github.com/spritewidget/spritewidget) - 用于构建复杂，高性能动画和2D 游戏的工具包，由 Viktor Lidholt 提供。

### 开源游戏

- [Flip](https://github.com/RedBrogdon/flutterflip) - Reversi 游戏，由 Andrew Brogdon 开发。
- [2048](https://github.com/anuranBarman/2048) - 2048 游戏，由 Anuran Barman 开发。
- [TRex](https://github.com/renancaraujo/trex-flame) - 著名 Chrome Trex 游戏的移植版，由 Renan C. Araújo 开发。
- [Crush](https://github.com/boeledi/flutter_crush) - 如 Candy Crush、Bejeweled 一样构建 Math-3 游戏的示例，由 Didier Boelens 开发。
- [Slide Puzzle](https://github.com/kevmoo/slide_puzzle) - 经典的滑块（15）拼图游戏，由 Kevin Moore 开发。
- [Tetris](https://github.com/boyan01/flutter-tetris) - 俄罗斯方块游戏，由 YangBin 开发。
- [Party Charades](https://github.com/vintage/party_flutter) - 派对字谜游戏，由 Kamil Rykowski 开发。
- [Ghost Rigger](https://github.com/Float-like-a-dash-Sting-like-a-dart/GhostRigger) - 像素朋克风格的拼图游戏，由 Iain Smith 和 Julio Ernesto Rodríguez Cabañas 开发。
- [Space Empires](https://github.com/SatyamX64/Space-Empires) - 一款 4X 太空主题的策略游戏，由 Satyam Sharma 开发。

#### 游戏引擎资源

- [Awesome Flame](https://github.com/flame-engine/awesome-flame) - Flame 游戏引擎的精选列表，包含最佳 Flame 游戏、项目、库、工具、教程、文章等，由 Flame Engine 维护。

## 开源App

- [It's All Widgets · 开源应用](https://itsallwidgets.com/open-source) - 按应用场景找可读源码的项目。复用前先核对具体仓库的许可和依赖。

### 动画与交互

- [History Of Everything](https://github.com/2d-inc/HistoryOfEverything) - 人类历史的动画垂直时间线，由 2D, Inc 开发。
- [AppFlowy](https://github.com/AppFlowy-IO/appflowy) - 开源的 Notion 替代方案。你对数据和自定义有绝对控制。使用 Flutter 和 Rust 构建，由 AppFlowy 团队 开发。

### 应用示例

[StoryPad 的日记与附件](docs/apps.md#storypad) · [Table Habit 的离线打卡与同步](docs/apps.md#table-habit)

读老项目时，可以先用[离线工具检查依赖](docs/migration.md#在真实项目里试一次)，再决定是否投入时间配置环境。

- [Openreads](https://github.com/mateusz-bak/openreads/tree/d3c5632db05746e4b843825ebab014ef94185efb/lib) - 阅读记录应用。按[新增一本书的调用顺序](docs/apps.md#openreads)阅读表单、状态和数据库。
- [Meme Chat](https://github.com/efortuna/memechat) - 使用 Flutter 开发的聊天 App，该 App 用到了 Firebase，Google 登录，摄像头等。
- [Flitter](https://github.com/dart-flitter/flitter) - 使用 Flutter 开发的 Gitter 客户端，该 App 用到了 Redux 与 Jaguar，由 Hadrien Lejard 和 Kevin Segaud 提供。
- [Lime](https://github.com/fablue/lime-flutter) - 使用 Flutter 开发的 Lime 客户端。
- [NewsBuzz](https://github.com/theankurkedia/NewsBuzz) - 使用 News API 在 Flutter 中创建的新闻 App 用于获取实时数据，Firebase 用作后端和身份验证器，由 Ankur Kedia 提供。
- [DroidKaigi2018-flutter](https://github.com/konifar/droidkaigi2018-flutter) - DroidKaigi 2018东京的非官方会议 App ，由 konifar 提供。
- [Music Player](https://github.com/iampawan/Flutter-Music-Player) - 全功能音乐播放器 App，由 Pawan Kumar 提供。
- [WhatTodo](https://github.com/burhanrashid52/WhatTodo) - Flutter 实现的的简单 Todo App，可以每天跟踪您的任务，由 Burhanuddin Rashid 提供。
- [BookSearch](https://github.com/Norbert515/BookSearch) - Flutter 实现的带有搜索功能的电子书，由 Norbert515提供。
- [Cinematic](https://github.com/aaronoe/FlutterCinematic) - Flutter 实现的 Cinematic 客户端，由 Aaron Oertel 提供。
- [Trace](https://github.com/trentpiercy/trace) - 现代而强大的加密投资组合和市场资源管理器，由 Trent Piercy 提供。
- [Tourism](https://github.com/bluemix/tourism-demo) - 基于 redux w / animations＆i18n 的旅游应用程序，由 blueMix 提供。
- [TailorMade](https://github.com/jogboms/tailor_made) - 结合使用 ReBLoC 和 Firebase Cloud Store 和功能来管理时装设计师的日常工作，由 Jeremiah Ogbomo。
- [Enigma](https://github.com/AmitJoki/Enigma) - 端到端加密的隐私聊天，由 AmitJoki。
- [Pokedex](https://github.com/hungps/flutter_pokedex) - Pokedex 应用程序具有精美的用户界面和流畅的动画，由 Hung Pham 提供。
- [GitJournal](https://github.com/GitJournal/GitJournal) - 在 Git Repo 中记录数据，由 Vishesh Handa 提供。
- [AuthPass](https://github.com/authpass/authpass) - 与手机和台式机兼容的 Keepass 密码管理器，由 hpoul 提供。
- [Fwitter](https://github.com/TheAlphamerc/flutter_twitter_clone) - 使用 Firebase 解决方案的完整 Twitter 克隆，由 Sonu Sharma 提供。
- [Harpy](https://github.com/robertodoering/harpy) - 由 Roberto Doering 开发的功能丰富的 Twitter 客户端。

## 实用工具

- [melos](https://pub.dev/packages/melos) - 为多包仓库批量运行任务、管理版本。[和 pub workspace 怎么分工](docs/selection.md#多包仓库)。
- [Flutter 依赖体检](tools/pubcheck/) - 在本机核对停用包和 Dart SDK 下限，可输出 JSON。
- [json-to-dart](https://www.devio.org/io/tools/json-to-dart/) - JSON在线转Dart工具，支持空安全![ new](docs/assets/ico_new.gif)。请先去除示例中的敏感数据。
- [Launcher Icons](https://github.com/fluttercommunity/flutter_launcher_icons) - 由 Mark O'Sullivan 和 Franz Silva 轻松生成应用程序的启动器图标。
- [FlutterIcon](https://www.fluttericon.com/) - Mike Hoolehan 的图标集生成器。
- [FVM](https://github.com/btwld/fvm) - 为不同项目选择和管理 Flutter SDK 版本。
- [Environment Configuration](https://github.com/TatsuUkraine/dart_environment_config) - CLI 工具，用于为应用程序环境生成`.env`配置文件，由 TatsuUkraine 创建。
- [Flutter Flavorizr](https://github.com/AngeloAvv/flutter_flavorizr) - CLI 实用工具，可在不到3分钟的时间内轻松为 Android 和 iOS 生成不同的应用程序风格，由 Angelo Cassano 创建。
- [FlutterGen](https://github.com/FlutterGen/flutter_gen) - 用于生成图像、字体、颜色等的资产代码的生成器，摆脱基于字符串的 API。
- [Very Good Cli](https://github.com/VeryGoodOpenSource/very_good_cli) - Dart 的非常好的命令行界面工具，由 Very Good Ventures 创建。
- [Flutter Sidekick](https://github.com/leoafarias/sidekick) - 简单的应用程序，使 Flutter 开发更加愉快，由 Leo Farias 创建。
- [DroidXRay](https://github.com/XueHua-s/DroidXRay/blob/13d2d2d5370c0dd82c0f38a58343560a0a498f5a/docs/cross-platform.zh-CN.md#flutter-322) - 开源 Android 进程内浏览器调试台（113 KB）与 AI MCP 服务，支持免 Root 查改 Flutter Android 的 `sqflite` 数据库并一键导出 `.db`、读写 `FlutterSharedPreferences`/MMKV、投射真机 `FlutterSurfaceView` 画面并通过 `MethodChannel` 暴露自定义状态，`profile`/`release` 空壳增量 `< 2 KB`（[免连真机在线试玩](https://droidxray.pages.dev/demo/?lang=zh-CN)）。

### 端到端测试

- [patrol](https://pub.dev/packages/patrol/example) - 用真实系统弹窗测试 Flutter 的授权流程。[相册授权测试步骤](docs/selection.md#相册和权限)。

### VS Code

- [Awesome Snippets](https://marketplace.visualstudio.com/items?itemName=Nash.awesome-flutter-snippets) - 常用类和方法的集合，由 Nash 提供。
- [Flutter Files](https://marketplace.visualstudio.com/items?itemName=gornivv.vscode-flutter-files) - 通过上下文菜单快速生成 BLoC 模板文件，由 Gorniv 提供。
- [Flutter Intl](https://marketplace.visualstudio.com/items?itemName=localizely.flutter-intl) - i18n 从 arb 文件绑定，由 Localizely 提供。

### IntelliJ / Android Studio

- [Enhancement_Suite](https://github.com/marius-h/flutter_enhancement_suite) - 搜索 pub.dev 库，更新版本，Bloc，Snippet 等，由 Marius Höfler 提供。
- [Flutter Intl](https://plugins.jetbrains.com/plugin/13666-flutter-intl) - 从 ARB 文件生成国际化绑定。

### 桌面应用

- [Golang Desktop Embedder](https://github.com/go-flutter-desktop/go-flutter) - Golang 桌面应用的 Flutter 嵌入器，由 Pierre Champion 开发。
- [Native Shell](https://github.com/nativeshell/nativeshell) - Flutter 的实验性嵌入器，由 Matej Knopp 开发。
- [Rust Desktop Embedder](https://github.com/flutter-rs/flutter-rs) - Rust 桌面应用的 Flutter 嵌入器，由 juju 开发。
- [bitsdojo_window](https://github.com/bitsdojo/bitsdojo_window) - 自定义 Windows 窗口的绘制样式，由 BitsDojo 开发。
- [Raspberry Pi Embedder](https://github.com/ardera/flutter-pi) - 适用于树莓派的轻量级嵌入器，由 Hannes Winkler 开发。
- [Fluent UI](https://github.com/bdlukaa/fluent_ui) - Microsoft 的 Fluent Design System 在 Flutter 中的实现，由 Bruno D'Luka 开发。
- [MacOS UI](https://github.com/macosui/macos_ui) - 实现当前 MacOS 设计语言的小部件和主题，由 Groovin Chip 开发。
- [Ubuntu Yaru](https://github.com/ubuntu/yaru.dart) - Ubuntu 桌面的独特外观和风格，由 Ubuntu 开发。
- [Awesome Flutter Desktop](https://github.com/leanflutter/awesome-flutter-desktop) - 与 Flutter 桌面相关的精选资源列表，由 LeanFlutter 维护。

## 书籍

以下是早期 Flutter 书目，适合查阅概念和项目思路。示例使用的 SDK 版本以相应版次为准。

- Beginning App Development with Flutter — Rap Payne
- Beginning Flutter — Marco Napoli
- Flutter for Beginners — Alessandro Biessek
- Flutter in Action — Eric Windmill
- Learn Google Flutter Fast — Mark Clow
- Practical Flutter — Frank Zammetti

## 博客

### 中文

- [Flutter 中文博客](https://www.devio.org/tags/#Flutter) - 由[CrazyCodeBoy](https://www.imooc.com/t/4951150)倾力打造。

## 附加

- [Awesome Flutter Linux](https://github.com/jpnurmi/awesome-flutter-linux) - J-P Nurmi 整理的 Linux 软件包和项目。
- [面试问题](https://github.com/whatsupcoders/Flutter-Interview-Questions) - Whatsupcoders 收集的 Flutter 面试题，建议用官方文档复核答案。
- [国际化](https://docs.flutter.dev/ui/internationalization) - 处理文本、日期、数字格式和多语言适配。

## 社区

- [Flutter Dev Discord](https://discord.com/invite/N7Yshp4) - Flutter 官网列出的英文开发者社区。提问时附上最小示例和 SDK 版本，先去掉密钥与个人信息。
- [Flutter 社区](https://flutter.dev/community) · [Flutter Community 插件](https://github.com/fluttercommunity) · [OpenFlutter](https://github.com/OpenFlutter) · [r/FlutterDev](https://www.reddit.com/r/FlutterDev/)
- Flutter 中国开发者 QQ 交流群，1 群 `860708630`，2 群 `187818932`。[查看原群二维码](#开发者交流群)。
- 遇到失效链接、过时依赖或推广跳转，请[报告问题](https://github.com/crazycodeboy/awesome-flutter-cn/issues/new)。推荐资源前请先读[投稿规则](CONTRIBUTING.md)。

## 社区收录与排名

2026 年 12 月 13 日，本仓库有 **3,826 个 Star**。以下排名来自当天的 GitHub 话题页，按 Star 数从高到低排列。

| GitHub 话题 | 排名 | 仓库数 |
| --- | ---: | ---: |
| flutter-tutorial | **第 1 名** | 76 |
| flutter-navigation | **第 1 名** | 58 |
| flutter-components | **第 1 名** | 27 |
| flutter-plugins | 第 2 名 | 78 |
| flutter-app | 第 8 名 | 5,682 |

- 开源应用 `CoderTitan/mahuaPet` 在「学习资料和项目」中推荐了这份中文清单。
- Ecosyste.ms 的 Awesome 开源资源索引收录了本仓库。
- 2026 年 9 月 14 日至 20 日，本仓库连续 **7 天**进入第三方平台 GitTrend 的每日趋势榜。

[回到顶部](#)

## 致谢

中文清单由 [CrazyCodeBoy](https://github.com/crazycodeboy) 维护。感谢 [Solido/awesome-flutter](https://github.com/Solido/awesome-flutter) 提供原版横幅和早期目录，感谢 [BlueAquilae](https://twitter.com/BlueAquilae/status/1049315328835182592)、[Reply](docs/history.md#教程与完整应用) 和 [2Dimensions](https://github.com/2d-inc/HistoryOfEverything) 的交互演示，以及所有为中文清单[贡献内容的开发者](https://github.com/crazycodeboy/awesome-flutter-cn/graphs/contributors)。

<a href="https://github.com/crazycodeboy/awesome-flutter-cn/graphs/contributors" title="查看这份清单的贡献者"><img alt="Say Thanks" src="docs/assets/say-thanks.svg"></a>

[回到顶部](#) · [查看更新记录](https://github.com/crazycodeboy/awesome-flutter-cn/releases)

## MIT Licensed
