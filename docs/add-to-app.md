# 给现有 Android 和 iOS 项目接入 Flutter

[返回资源目录](../README.md) · [Flutter 官方接入概览](https://docs.flutter.dev/add-to-app) · [示例源码](https://github.com/flutter/samples/tree/main/add_to_app)

假设订单列表已经用原生代码写好，现在要用 Flutter 做订单详情。先把第一条路径走通，点订单 A 进入详情，按返回键回到列表，再点 B。第二次依然显示 A，通常值得先检查引擎复用和参数传递。

## 先跑通一个全屏页面

1. 用 `flutter create --template module order_detail` 创建模块，和原生工程放在同级目录。先让详情页只显示一个订单号和一个返回按钮。
2. Android 按[接入模块](https://docs.flutter.dev/add-to-app/android/project-setup)配置宿主构建，在清单中注册并[打开 FlutterActivity](https://docs.flutter.dev/add-to-app/android/add-flutter-screen)。
3. iOS 按[接入模块](https://docs.flutter.dev/add-to-app/ios/project-setup)配置宿主工程，用 [FlutterViewController](https://docs.flutter.dev/add-to-app/ios/add-flutter-screen) 展示详情。先确认原生导航栈由谁负责关闭这个页面。
4. 对照 [fullscreen](https://github.com/flutter/samples/tree/main/add_to_app/fullscreen) 在两个平台各跑一次加载、返回和重进。记录首次进入到首帧的耗时，再决定是否值得预热引擎。

## 按问题选示例

| 当前遇到的问题 | 先看哪个示例 | 怎么验收 |
| --- | --- | --- |
| App 团队希望直接集成预构建产物 | [prebuilt_module](https://github.com/flutter/samples/tree/main/add_to_app/prebuilt_module) | 干净环境能用约定版本的产物打出发布包 |
| Android 原生页面只嵌一个 Flutter 区域 | [android_view](https://github.com/flutter/samples/tree/main/add_to_app/android_view) | 滚动、键盘弹起和页面销毁都正常 |
| 要在列表与详情间传订单号和修改结果 | [books](https://github.com/flutter/samples/tree/main/add_to_app/books) 使用 Pigeon 演示 Android 宿主通信 | 连续打开 A、B 能收到不同 ID，取消操作不改列表 |
| 页面用到了相机等插件 | [plugin](https://github.com/flutter/samples/tree/main/add_to_app/plugin) | 拒绝权限后能返回，重进不会重复注册回调 |
| 两个 Flutter 实例需要独立状态 | [multiple_flutters](https://github.com/flutter/samples/tree/main/add_to_app/multiple_flutters) | 两边导航互不影响，重复开关后检查内存 |

## 发布前走一遍

- [ ] 约定进入参数、成功结果、取消和错误，宿主只处理一次退出事件。
- [ ] 如果引擎一直存活，后续订单号通过通信接口传入。验证首屏初始路由和后续导航两条路径。
- [ ] Flutter 内还有子页面时，系统返回先退一层。到详情根页面再返回原生列表。
- [ ] 冷启动、热启动、断网、切后台再回来都试一次。记录首帧、页面关闭后的内存和异常日志。
- [ ] 用目标设备和发布构建验收。保留可切回原生详情的入口，确认回退流程。

这是一份接入路线和验收清单。官方示例有各自的构建要求，请以对应目录的 README 为准。
