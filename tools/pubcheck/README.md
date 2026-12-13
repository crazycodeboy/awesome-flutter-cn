# Flutter 依赖体检

[下载离线版](https://github.com/crazycodeboy/awesome-flutter-cn/releases/download/v2026.12.13/flutter-pubcheck.html) · [12 组迁移建议](../../docs/migration.md) · [回到资源目录](../../README.md)

用浏览器打开下载的 `flutter-pubcheck.html`，点击「清空」再粘贴 `pubspec.yaml`。检查在本地执行，页面没有外部脚本和统计请求。点击项目、作者或文档链接会打开 GitHub。

## 命令行

需要 Dart 3.4 至 3.x。先在本目录运行以下命令，首次获取工具依赖需要联网。

```sh
dart pub get
dart run bin/check.dart fixtures/old.yaml
dart run bin/check.dart --json --strict /path/to/my_app
```

第二行会列出 4 个停用包和一个 Dart 下限提示。第三行把路径换成自己的项目目录或单个 YAML 文件，路径有空格时请加引号。工具只读目标文件，不调用目标工程的构建脚本。

| 退出码 | 含义 |
| --- | --- |
| 0 | 检查完成。默认模式有提示时也返回 0 |
| 1 | 开启 `--strict` 后发现停用包或 SDK 提示 |
| 2 | 参数、读取或解析出错。诊断写到标准错误 |

`--json` 输出 UTF-8 JSON。`checked` 是按公开源核对的包名数，`skipped` 是其他来源数，`matches` 为命中详情，`sdkWarning` 为空时表示本次没有 SDK 提示。

## 检查范围

- 仅读取一个文件的 `dependencies`、`dev_dependencies` 和 `dependency_overrides`，同名时优先检查覆盖项。显式的 Git、路径、SDK 和非 pub.dev 托管源会跳过。未指定来源时按 pub.dev 处理，使用自建镜像或私有默认源时需自行确认。
- 只匹配内置清单和 Dart SDK 下限，不解析工作区其他包、`pubspec_overrides.yaml`、锁文件或传递依赖。不会验证包的版本组合、构建结果和平台兼容性。
- 规则快照见 [lib/check.dart](lib/check.dart)。YAML 最多 20 万个 UTF-16 代码单元。请使用自己的文件，不要在公开 Issue 中粘贴内部地址或凭据。

## 测试和生成离线版

```sh
dart format --output=none --set-exit-if-changed bin lib test tool web
dart analyze
dart run test/check_test.dart
dart run tool/build.dart
```

最后一条命令需要完整 Dart SDK，会把同一套检查逻辑编译到 `build/flutter-pubcheck.html` 并嵌入依赖许可。发布前请断网打开，确认示例显示 4 个命中，清空后结果消失，格式错误会显示提示。
