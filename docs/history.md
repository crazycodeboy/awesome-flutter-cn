# Flutter 历史参考

[返回中文清单](../README.md) · [迁移指南](migration.md) · [选型对照](selection.md)

这里保留 82 项旧代码的原始入口和作者信息。找旧教程的实现可以按下面的分类查，也可以直接搜索包名。新建项目时，请另查当前维护者、发布版本和示例工程。

2026-12-13 核对了 79 个 GitHub 仓库和 3 个 pub.dev 包。25 个仓库已归档，65 项声明的 Dart 下限早于 2.12，其中 9 项同时符合这两个条件。Planets 没有声明 SDK 下限，单列为布局演进示例。

- `已归档` 只描述链接指向的仓库。后续维护者可能另有仓库或已发布新包。
- `旧版 Dart` 依据所列快照根目录或指定包的 `pubspec.yaml`。只看到 `<3.0.0` 上限不足以判断兼容性，参见 [Dart 3 迁移说明](https://dart.dev/resources/dart-3-migration)。
- 复查时点开条目末尾的版本或 SDK 声明。恢复到主目录前，先给出可复现的构建记录或现行维护入口。

[界面组件（13）](#界面组件) · [地图与图表（9）](#地图与图表) · [导航与登录（6）](#导航与登录) · [分析与媒体（9）](#分析与媒体) · [模板与识别（10）](#模板与识别) · [设备与系统服务（10）](#设备与系统服务) · [状态与动画（6）](#状态与动画) · [教程与完整应用（16）](#教程与完整应用) · [开发工具（3）](#开发工具)

## 界面组件

复刻交互时先分离动画和布局，在新项目中验证大字体、横屏和减少动画设置。[返回组件目录](../README.md#组件)

- [生成艺术](https://github.com/Solido/flutter-d-art) `旧版 Dart` - Robert Felker 创建的生成艺术作品。　[SDK `>=2.4.0 <3.0.0`](https://github.com/Solido/flutter-d-art/blob/b15049640eaec2e52101da6e458a63d814eca92c/pubspec.yaml#L17)
- [Radial Menu](https://github.com/xqwzts/flutter_radial_menu) `旧版 Dart` - 动画径向菜单，由 Victor Choueiri 创建。　[SDK `>=1.19.0 <2.0.0`](https://github.com/xqwzts/flutter_radial_menu/blob/09494b6239a6218d851b014115c4a6b08826c27f/pubspec.yaml#L16)
- [Flip Panel](https://github.com/hnvn/flutter_flip_panel) `旧版 Dart` - 带有内置动画的翻转面板，由 HungHD 创建。　[SDK `>=1.20.1 <3.0.0`](https://github.com/hnvn/flutter_flip_panel/blob/408bd38034a4996eb8ec5131dd495cb018fbc436/pubspec.yaml#L8)
- [Flushbar](https://github.com/AndreHaueisen/flushbar) `旧版 Dart` - 高度可配置的 Snackbar，由 Andre Haueisen 创建。　[SDK `>=2.7.2 <3.0.0`](https://github.com/AndreHaueisen/flushbar/blob/a259aad4c5abdd1a905ccefb6f78a838062d7168/pubspec.yaml#L15)
- [Snaplist](https://github.com/ariedov/flutter_snaplist) `旧版 Dart` - 创建可捕捉的列表视图，由 David Leibovych 创建。　[SDK `>=2.2.0 <3.0.0`](https://github.com/ariedov/flutter_snaplist/blob/ae735207d8dc93658843cc801bf3965b2320359b/pubspec.yaml#L8)
- [Pin Code](https://github.com/LiewJunTung/pin_code_text_field) `已归档` `旧版 Dart` - 用于登录和 OTP 的动画和可定制的 Pin 码，由 Liew Jun Tung 创建。　[SDK `>=2.0.0-dev.68.0 <3.0.0`](https://github.com/LiewJunTung/pin_code_text_field/blob/40c3596657acde97691e076ef9a442c693c676bd/pubspec.yaml#L8)
- [Slide Container](https://pub.dev/packages/slide_container) `旧版 Dart` - 以平滑阻尼运动的方式垂直和水平滑动，由 Quentin Le Guennec 创建。　[slide_container 1.1.3](https://pub.dev/packages/slide_container/versions/1.1.3)
- [Animated Selection Slide](https://github.com/bilketay/animated_selection_slide) `旧版 Dart` - 通过滑动实现动画化的选择小部件，由 Sezgin Bilgetay 创建。　[SDK `>=2.1.0 <3.0.0`](https://github.com/bilketay/animated_selection_slide/blob/2d319bd2aefa16b2a26c977df17d7ddec8cff5f9/pubspec.yaml#L17)
- [Flutter Tags](https://github.com/Dn-a/flutter_tags) `旧版 Dart` - 带有不同自定义选项的标签小部件，由 Di Natale Antonino 创建。　[SDK `>=2.0.0 <3.0.0`](https://github.com/Dn-a/flutter_tags/blob/cf6d3f861354ca4d355bf38d87562432a46878f8/pubspec.yaml#L8)
- [RangeSlider](https://github.com/boeledi/RangeSlider) `旧版 Dart` - 滑动选择范围的 Flutter 组件，由 Didier Boelens 提供。　[SDK `>=1.19.0 <3.0.0`](https://github.com/boeledi/RangeSlider/blob/67b9b58d732f79ea02ccc737666625f97219f48d/pubspec.yaml#L7)
- [Fluid Slider](https://github.com/rvamsikrishna/flutter_fluid_slider) `旧版 Dart` - 具有最小设计和流体状动画的滑块，由 Vamsi Krishna 提供。　[SDK `>=2.0.0-dev.68.0 <3.0.0`](https://github.com/rvamsikrishna/flutter_fluid_slider/blob/4fd6dc4dd421d85aa0324cf94710f06f097436b3/pubspec.yaml#L9)
- [Unicorn Speed Dial](https://github.com/tiagojencmartins/unicornspeeddial) `旧版 Dart` - 带有快速拨号 Flutter 浮动动作按钮 ，由 Tiago Martins 提供。　[SDK `>=2.0.0-dev.28.0 <3.0.0`](https://github.com/tiagojencmartins/unicornspeeddial/blob/15bdedf8932dd60cd45f0f57da47a6d03b79b69c/pubspec.yaml#L19)
- [视差图片](https://github.com/pulyaevskiy/parallax-image) `旧版 Dart` - 由 Anatoly Pulyaevskiy 制作的视差图片效果。　[SDK `>=2.0.0-dev <3.0.0`](https://github.com/pulyaevskiy/parallax-image/blob/ef9bbaf0ea73ec55ac63392f841a2d0eb0788c99/pubspec.yaml#L8)

## 地图与图表

旧仓库和现在的同名包可能来自不同维护者。先核对地图服务和坐标系，再用固定地点复测。[查看地图选项](../README.md#地图)

- [早期 Google Map View](https://github.com/apptreesoftware/flutter_google_map_view) `已归档` `旧版 Dart` - AppTree Software 的历史实现。　[SDK `>=2.0.0-dev.28.0 <3.0.0`](https://github.com/apptreesoftware/flutter_google_map_view/blob/e1081dfa2e191e8a48dab098b0597aaac6834f7c/pubspec.yaml#L13)
- [早期 Map 示例](https://github.com/apptreesoftware/flutter_map) `旧版 Dart` - AppTree Software 的 Leaflet 风格地图实现。　[SDK `>=2.2.2 <3.0.0`](https://github.com/apptreesoftware/flutter_map/blob/646ba77b7d60a6b636555e359af2a7d3bf24ac51/pubspec.yaml#L9)
- [Mapbox GL](https://github.com/mapbox/flutter-mapbox-gl) `旧版 Dart` - 交互式，可定制的矢量地图。　[SDK `>=2.0.0-dev.68.0 <3.0.0`](https://github.com/mapbox/flutter-mapbox-gl/blob/0389d3e1584bb47deef438a77ab6ad28afa199d1/pubspec.yaml#L8)
- [AMap](https://github.com/fluttify-project/amap_map_fluttify) `已归档` `旧版 Dart` - 高德地图插件，由 fluttify-project。　[SDK `>=2.6.0 <3.0.0`](https://github.com/fluttify-project/amap_map_fluttify/blob/0628b07e0027a05ee27221136abd7212bb479d9c/pubspec.yaml#L8)
- [环形图](https://github.com/xqwzts/flutter_circular_chart) `旧版 Dart` - 由 Victor Choueiri 制作的动画径向和饼图。　[SDK `>=2.0.0-dev.68.0 <3.0.0`](https://github.com/xqwzts/flutter_circular_chart/blob/f9edf394af850c752e20585c62dfc396a1779437/pubspec.yaml#L16)
- [Sparkline](https://github.com/xqwzts/flutter_sparkline) `旧版 Dart` - 由 Victor Choueiri 制作的 Sparkline 图表。　[SDK `>=2.0.0-dev.58.0 <3.0.0`](https://github.com/xqwzts/flutter_sparkline/blob/208e3750154aef4a5fb21aa44a6c8aafc1f9f7d7/pubspec.yaml#L16)
- [Charts](https://github.com/google/charts) `已归档` - Google Charts 团队制作。　[源码快照](https://github.com/google/charts/tree/fcd0c524ac573ae4d0b79f3bdd6491fbbcdbfb61)
- [FCharts](https://github.com/thekeenant/fcharts) `旧版 Dart` - 美观、响应式、动画效果的图表，由 Keenan Thompson 制作。　[SDK `>=2.0.0-dev.28.0 <3.0.0`](https://github.com/thekeenant/fcharts/blob/52b9d1ae45df422c773cf575b895f1d20eb07526/pubspec.yaml#L21)
- [Echarts](https://github.com/entronad/flutter_echarts) `已归档` - 大量高级响应式图表集合，由 LIN Chen 制作。　[源码快照](https://github.com/entronad/flutter_echarts/tree/1014dec62841b05cf4e16e33ffcd3e4ffdfd9da3)

## 导航与登录

旧登录示例适合读交互流程。平台回调和深链配置请从[当前入口](../README.md#身份验证)重新核对。

- [PageView Indicator](https://github.com/leocavalcante/page_view_indicator) `旧版 Dart` - 为 PageView 构建页面指示器，由 Leo Cavalcante 制作。　[SDK `>=2.0.0 <3.0.0`](https://github.com/leocavalcante/page_view_indicator/blob/ee258797198851ae4d97ee06e37b9782b5d39adf/pubspec.yaml#L16)
- [深层链接导航](https://github.com/Dennis-Krasnov/Flutter-Deep-Link-Navigation) `旧版 Dart` - 在 Flutter 中实现完整的深层链接导航的优雅抽象，由 Dennis Krasnov 制作。　[SDK `>=2.2.2 <3.0.0`](https://github.com/Dennis-Krasnov/Flutter-Deep-Link-Navigation/blob/5010892aa229c9827514e61012245ae815c8bf7e/pubspec.yaml#L10)
- [Login](https://github.com/rodydavis/flutter_login) `旧版 Dart` - 支持 Face ID, Touch ID, 和 指纹识别验证的 Flutter 库，由 Rody Davis 提供。　[SDK `>=2.6.0 <3.0.0`](https://github.com/rodydavis/flutter_login/blob/fb9078f355d525bd80521b464a912870beaf9964/pubspec.yaml#L7)
- [Facebook Login](https://github.com/roughike/flutter_facebook_login) `已归档` `旧版 Dart` - 使用原生 Android 和 iOS 的 Facebook 登录 SDK 进行身份验证 Iiro Krankka。　[SDK `>=2.0.0-dev.28.0 <3.0.0`](https://github.com/roughike/flutter_facebook_login/blob/cb145777ef98239758f9dec3ec9c9ad1155c3f0b/pubspec.yaml#L22)
- [Apple Sign-In](https://github.com/tomgilder/flutter_apple_sign_in) `旧版 Dart` - 苹果登录插件，由 Tom Gilder。　[SDK `>=2.2.2 <3.0.0`](https://github.com/tomgilder/flutter_apple_sign_in/blob/02d59685ca4e605c22a112660cfefc90de37013d/pubspec.yaml#L8)
- [Masked Text](https://github.com/bhrott/flutter-masked-text) `旧版 Dart` - 由 Ben-hur Santos Ott 制作的带有自定义和货币格式的蒙版文本。　[SDK `>=1.23.0 <3.0.0`](https://github.com/bhrott/flutter-masked-text/blob/01048013b8d2ae63ead66cba1fb497ff4dad3e52/pubspec.yaml#L16)

## 分析与媒体

迁移播放器时分开检查音效、锁屏控制和后台恢复。[对比音频方案](selection.md#音效和后台播放)

- [Usage](https://github.com/dart-archive/usage) `已归档` - 用于命令行、Web 和 Flutter 应用程序的 Google Analytics 封装。　[源码快照](https://github.com/dart-archive/usage/tree/be406f0a19343afd021c79e5aebecdd6074a1531)
- [Pure Mixpanel](https://github.com/seenickcode/pure_mixpanel) `旧版 Dart` - 用于流行的 Mixpanel.com 的分析工具，由 Nick Manning 制作。　[SDK `>=2.0.0 <=3.0.0`](https://github.com/seenickcode/pure_mixpanel/blob/2c13d5f44ac81d98c420fa504ede7f32f072c58d/pubspec.yaml#L17)
- [GenLang](https://github.com/AkoWu101/gen_lang) `旧版 Dart` - 国际化代码生成器，由 King Wu 制作。　[SDK `>=2.0.0 <3.0.0`](https://github.com/AkoWu101/gen_lang/blob/7f14668bf9568643fdb918f1233a80b267fced2d/pubspec.yaml#L9)
- [Flutter Translate](https://github.com/Jesway/flutter_translate) `已归档` - 国际化（i18n）库，由 Florin Bratan 制作。　[源码快照](https://github.com/Jesway/flutter_translate/tree/c4e46902ecf15a2746e3ed07f2a7c5ecf1b8b833)
- [Flutterial](https://github.com/rxlabz/panache) `已归档` - Flutter 材料主题浏览器，由 Erick Ghaumez 制作。　[源码快照](https://github.com/rxlabz/panache/tree/6b2eb7e068e076634236654b97e376a88cee965f)
- [Flutter Audio Recorder](https://github.com/rmbrone/flutter_audio_recorder) `已归档` `旧版 Dart` - 提供完整的录音控制和访问录音详细信息，如电平测量，由 Wenyan Li 制作。　[SDK `>=2.1.0 <3.0.0`](https://github.com/rmbrone/flutter_audio_recorder/blob/266e82fdaa6c29be4bf75ee68a0985c074c855bb/pubspec.yaml#L10)
- [Audio Recorder](https://github.com/ZaraclaJ/audio_recorder) `旧版 Dart` - 录制音频并将其存储在本地，由 Jordan Alcaraz 制作。　[SDK `>=2.0.0-dev.40.0.flutter-f981f09760 <3.0.0`](https://github.com/ZaraclaJ/audio_recorder/blob/9192dfadc72724b3c45f1b66ccf61c3198ddc3f4/pubspec.yaml#L14)
- [AssetsAudioPlayer](https://github.com/florent37/Flutter-AssetsAudioPlayer) `已归档` - 同时播放来自资源/网络/文件的音频，并显示通知 [android / ios / web / macos]。　[源码快照](https://github.com/florent37/Flutter-AssetsAudioPlayer/tree/28a7f52db65fd8b8ac0bdc39013d3de978c8a375)
- [Speech Recognition](https://github.com/rxlabz/speech_recognition) `已归档` `旧版 Dart` - 语音转文本，由 Erick Ghaumez 制作。　[SDK `>=2.0.0 <3.0.0`](https://github.com/rxlabz/speech_recognition/blob/7237ac25a03c48d6df172ea9af21dc62a935fa60/pubspec.yaml#L7)

## 模板与识别

复用界面时可先接本地数据。识别示例需核对模型和设备要求。[返回模板](../README.md#模板)

- [天气应用](https://github.com/alessandroaime/Weather) `已归档` - 使用 Canvas 和动画的天气应用，由 Alessandro Aime 制作。　[源码快照](https://github.com/alessandroaime/Weather/tree/d8f701b8a89ff19a6676c9e77bb299b0e9d3a358)
- [Cupertino 设置](https://github.com/matthinc/flutter_cupertino_settings) `已归档` - iOS 设置，由 Matthias Rupp 制作。　[源码快照](https://github.com/matthinc/flutter_cupertino_settings/tree/5edb0476d73ecfbc1857d6f9f9eddaf507344f5e)
- [漂亮的登录界面](https://github.com/huextrat/TheGorgeousLogin) `旧版 Dart` - 设计优美且流畅的登录模板，由 Hugo Extrat 制作。　[SDK `>=2.7.0 <3.0.0`](https://github.com/huextrat/TheGorgeousLogin/blob/7d002fd891e8534eda323f88366f1dbf647be38d/pubspec.yaml#L8)
- [绘图应用](https://github.com/soupjake/drawapp) `旧版 Dart` - 示例绘图应用，展示如何允许用户在画布上绘图，并提供颜色选择器和画笔粗细调节器，由 Jake Gough 制作。　[SDK `>=2.0.0 <3.0.0`](https://github.com/soupjake/drawapp/blob/f2d598b7eba06bfc703ab914df62c6fa0a453cfa/pubspec.yaml#L13)
- [入门套件](https://github.com/AkoWu101/flutter_starter_kit) `旧版 Dart` - App Store 实现，用于学习 Bloc、RxDart、Sqflite、Fluro 和 Dio，由 King Wu 制作。　[SDK `>=2.0.0-dev.68.0 <3.0.0`](https://github.com/AkoWu101/flutter_starter_kit/blob/6b72bc03a21a4802a4583ea51f3b2fd7c0e98f71/pubspec.yaml#L17)
- [克隆 UI 挑战](https://github.com/javico2609/flutter-challenges) `旧版 Dart` - 一系列有用的 UI 克隆，由 Javier González 制作。　[SDK `>=2.2.2 <3.0.0`](https://github.com/javico2609/flutter-challenges/blob/837d694fccc93df6cc58127500015029e84b9581/pubspec.yaml#L13)
- [FlutterFoodybite](https://github.com/JideGuru/FlutterFoodybite) `旧版 Dart` - 优美的美食应用 UI 模板，由 JideGuru 制作。　[SDK `>=2.1.0 <3.0.0`](https://github.com/JideGuru/FlutterFoodybite/blob/8987c1a5e0f7c3bae647adb10fe692a312407d6d/pubspec.yaml#L17)
- [美观的时间轴](https://github.com/JHBitencourt/beautiful_timelines) `旧版 Dart` - 一组美观的时间轴，由 Julio Bitencourt 制作。　[SDK `>=2.7.0 <3.0.0`](https://github.com/JHBitencourt/beautiful_timelines/blob/8d46f5404fcfb348132f8bc70b703f4ed99de40f/pubspec.yaml#L9)
- [早期 MLKit](https://github.com/azihsoyn/flutter_mlkit) `旧版 Dart` - 原有 ML Kit 插件代码。　[SDK `>=2.0.0-dev.28.0 <3.0.0`](https://github.com/azihsoyn/flutter_mlkit/blob/73ab72372d70ca78fc3f3b9290f1fc070826bcb6/pubspec.yaml#L53)
- [Google Mobile Vision](https://github.com/edufolly/flutter_mobile_vision) `旧版 Dart` - 由 Eduardo Folly 制作的 Google Mobile Vision 库。　[SDK `>=2.7.0 <3.0.0`](https://github.com/edufolly/flutter_mobile_vision/blob/7019a96c8ceadfc0772f0671117af3c221d3f9cc/pubspec.yaml#L7)

## 设备与系统服务

历史授权流程可能已经变化。分别测试首次允许、拒绝和从设置中撤销权限。[查看设备插件](../README.md#设备)

- [proximity_plugin](https://pub.dev/packages/proximity_plugin) `旧版 Dart` - 接近传感器的历史实现。　[proximity_plugin 1.0.2](https://pub.dev/packages/proximity_plugin/versions/1.0.2)
- [Geolocation](https://github.com/loup-v/geolocation) `旧版 Dart` - 功能齐全的地理定位插件，当前位置，位置更新，地理编码，地点等，由 Loup 提供。　[SDK `>=2.1.0 <3.0.0`](https://github.com/loup-v/geolocation/blob/b8269c32166bd78240b1964eb08de427504ee54d/pubspec.yaml#L9)
- [Badger](https://github.com/g123k/flutter_app_badger) `已归档` - 提供更新 APP 启动图标上的小红点能力的插件，由 Edouard Marquez 提供。　[源码快照](https://github.com/g123k/flutter_app_badger/tree/7a36a769b1d1eb42728dd5cc44c60a87e616dee5)
- [AppAvailability](https://github.com/pichillilorenzo/flutter_appavailability) `旧版 Dart` - 列出，启动并检查已安装的应用，由 Lorenzo Pichilli 提供。　[SDK `>=2.0.0-dev.68.0 <3.0.0`](https://github.com/pichillilorenzo/flutter_appavailability/blob/5ad0fd27f336c3cb3a5ffe738eb68c4fdae1b826/pubspec.yaml#L8)
- [Aeyrium Sensor](https://github.com/aeyrium/aeyrium-sensor) `旧版 Dart` - 一个插件，可以轻松访问 Android 和 iOS 设备上的 Pitch and Roll， Diego Velásquez 提供。　[SDK `>=2.0.0-dev.68.0 <3.0.0`](https://github.com/aeyrium/aeyrium-sensor/blob/ea8e09f7c0fb258fdc7bea4f8209292eb2a6a4a9/pubspec.yaml#L11)
- [Beacons](https://github.com/loup-v/beacons) `旧版 Dart` - Flutter beacons 插件，由 Loup 提供。　[SDK `>=1.19.0 <3.0.0`](https://github.com/loup-v/beacons/blob/eae28517218554315e5ccdccf9ed34de817a5f60/pubspec.yaml#L8)
- [Dialogflow](https://github.com/VictorRancesCode/flutter_dialogflow) `旧版 Dart` - 用于与 Dialogflow 轻松集成的插件，由 Victor Rances 开发。　[SDK `>=1.20.1 <3.0.0`](https://github.com/VictorRancesCode/flutter_dialogflow/blob/24949ff6a2c2a9e5aa94734a367d6d0058c85453/pubspec.yaml#L21)
- [Intercom](https://pub.dev/packages/intercom) `旧版 Dart` - 将 Intercom 集成到你的应用程序中，由 Maido Kaara 开发。　[intercom 0.0.5](https://pub.dev/packages/intercom/versions/0.0.5)
- [Place Dialog](https://github.com/pinkfish/flutter_places_dialog) `旧版 Dart` - 返回应用程序的地点的地点选择对话框，由 David Bennett 开发。　[SDK `>=1.19.0 <3.0.0`](https://github.com/pinkfish/flutter_places_dialog/blob/cf8acd43256d3c5f1487b8286d44c01d5c56652b/pubspec.yaml#L18)
- [App Rating](https://github.com/rodydavis/app_review) `已归档` `旧版 Dart` - 请求和撰写应用商店和 Google Play 的评论，由 Rody Davis 开发。　[SDK `>=2.1.0 <3.0.0`](https://github.com/rodydavis/app_review/blob/a4ccbe046261757d5028caa89119796692221a5d/pubspec.yaml#L9)

## 状态与动画

还原交互前先确认谁持有状态、何时销毁和如何测试。[返回框架目录](../README.md#框架)

- [Built redux](https://github.com/davidmarne/flutter_built_redux) `旧版 Dart` - 自动订阅 Redux Store 的包。基于 Built 模式，由 David Marne 开发。　[SDK `>=2.0.0 <3.0.0`](https://github.com/davidmarne/flutter_built_redux/blob/6903b3185f8b4ced13b03f3fb310e6a65e8829c3/pubspec.yaml#L22)
- [Inject](https://github.com/google/inject.dart) `已归档` - 编译时依赖注入，由 Google 开发。　[源码快照](https://github.com/google/inject.dart/tree/4ffd3d339d8b776b2bec8d95ae6d3d168856e76c)
- [Flux](https://github.com/google/flutter_flux) `已归档` `旧版 Dart` - Google 的 Flux 框架的实现。　[SDK `>=1.24.0 <3.0.0`](https://github.com/google/flutter_flux/blob/3072578fd3251b41234f4dd5123e1984751f3868/pubspec.yaml#L21)
- [Fish](https://github.com/alibaba/fish-redux) `旧版 Dart` - 阿里巴巴的 Redux 实现。　[SDK `>=2.2.0 <3.0.0`](https://github.com/alibaba/fish-redux/blob/40b853bfa0843e5bbe23e9217bae7598bb08bcf7/pubspec.yaml#L8)
- [Functional widget](https://github.com/rrousselGit/functional_widget) `已归档` - 代码生成器将小部件作为带有注释的函数编写，由 Remi Rousselet。　[源码快照](https://github.com/rrousselGit/functional_widget/tree/6e676977e53258f3aa5604927df3abde31939089)
- [Flutter-animation-set](https://github.com/YYFlutter/flutter-animation-set) `旧版 Dart` - 由 efoxTeam 开发，轻松构建动画集合。　[SDK `>=2.1.0 <3.0.0`](https://github.com/YYFlutter/flutter-animation-set/blob/c02c625a53383ee01aff4eafa2a873746544a46e/pubspec.yaml#L8)

## 教程与完整应用

建议从 [flutter-go、Taskist、Spacex-Go 的依赖检查](migration.md#在真实项目里试一次)开始。

- [Planets 源码](https://github.com/sergiandreplace/flutter_planets_tutorial) - 原教程链接已失效。可按 Sergi Martínez 的提交顺序阅读布局演进。旧示例未声明 Dart SDK 下限，运行前需检查兼容性。　[查看原声明](https://github.com/sergiandreplace/flutter_planets_tutorial/blob/31f3feac1b799bdcd649d121faf9330dd7ba478b/pubspec.yaml)
- [Todo List](https://github.com/lesnitsky/todolist_flutter) `旧版 Dart` - Andrei Lesnitsky 的待办事项示例，适合读列表和交互逻辑。　[SDK `>=2.0.0-dev.68.0 <3.0.0`](https://github.com/lesnitsky/todolist_flutter/blob/883a84a0027bc672fcfdb2d4b40bfbd809b12fb7/pubspec.yaml#L13)
- [Developer Quest](https://github.com/2d-inc/developer_quest) `旧版 Dart` - 成为技术领导者，消灭虫子，由 2D, Inc 开发。　[SDK `>=2.3.0-dev.0.1 <3.0.0`](https://github.com/2d-inc/developer_quest/blob/5574fd17c641207bfa898c4c3301334ca4650d38/pubspec.yaml#L16)
- [flutter-go](https://github.com/alibaba/flutter-go) `旧版 Dart` - 阿里巴巴的中文组件示例，包含 `share`、`package_info` 等历史依赖。　[SDK `>=2.1.0 <3.0.0`](https://github.com/alibaba/flutter-go/blob/a41b2124278e9f17d222ec1cea2ace3042be03f7/pubspec.yaml#L13)
- [FlutterGram](https://github.com/mdanics/fluttergram) `旧版 Dart` - 使用 Firebase / Firestore 实现 Flutter 版的 Instagram App，由 MDanics 提供。　[SDK `>=2.10.0 <3.0.0`](https://github.com/mdanics/fluttergram/blob/d372cfd8e34994af5f774a25b3d4ae147d3965aa/pubspec.yaml#L6)
- [Beer-Me-Up](https://github.com/benoitletondor/Beer-Me-Up) `已归档` - Flutter 实现啤酒日志 App，由 Benoit Letondor 提供。　[源码快照](https://github.com/benoitletondor/Beer-Me-Up/tree/dad62c7ac6dfcc04339676f84ad46e362227a0e2)
- [Taskist](https://github.com/huextrat/Taskist) `旧版 Dart` - Taskist 是任务管理的 ToDo List App，由 Hugo EXTRAT 提供。　[SDK `>=2.0.0-dev.68.0 <3.0.0`](https://github.com/huextrat/Taskist/blob/032d2ed54f196da216d77efcb4f17d9b1c989b08/pubspec.yaml#L7)
- [Trinity Orientation @ Univ Toronto](https://github.com/matthewtory/trinity-orientation-2018) `已归档` - 多伦多大学迎新周，由 Matthew Tory 提供。　[源码快照](https://github.com/matthewtory/trinity-orientation-2018/tree/1ac61365e41c25bf84113209cbcaebfa2bc725a3)
- [Transform Widget](https://github.com/DrPaulT/flutter-engine-test) `旧版 Dart` - 图像小部件作为3D 游戏引擎精灵，由 Paul Thomas 提供。　[SDK `>=2.0.0-dev.68.0 <3.0.0`](https://github.com/DrPaulT/flutter-engine-test/blob/69652b3b693b3b119574c25f0381c51607da9a0f/pubspec.yaml#L13)
- [Deer](https://github.com/aleksanderwozniak/deer) `旧版 Dart` - 使用 BLoC 模式构建的简约 Todo Planner，由 Aleksander Woźniak 提供。　[SDK `>=2.1.0 <3.0.0`](https://github.com/aleksanderwozniak/deer/blob/5d8fce120da1365febabbf15ea8a41e716a37b1f/pubspec.yaml#L13)
- [Instory](https://github.com/InvertedX/instory) `已归档` `旧版 Dart` - 具有精美 UI 的 Instagram 故事下载器，由 Sarath 提供。　[SDK `>=2.1.0 <3.0.0`](https://github.com/InvertedX/instory/blob/f3e8aa410bddb5cc64ee6dc2e823c041cddfe733/pubspec.yaml#L17)
- [Spacex-Go](https://github.com/jesusrp98/spacex-go) `旧版 Dart` - 简单但功能强大的开源 SpaceX 启动跟踪器，由 jesusrp98提供。　[SDK `>=2.10.0 <3.0.0`](https://github.com/jesusrp98/spacex-go/blob/e797faead94125b1aee0ee750c9b0be53bac1d0d/pubspec.yaml#L7)
- [Superhero Interaction](https://github.com/pinkeshdarji/SuperHeroInteraction) `旧版 Dart` - 酷超级英雄互动动画，由 Pinkesh Darji 提供。　[SDK `>=2.1.0 <3.0.0`](https://github.com/pinkeshdarji/SuperHeroInteraction/blob/9da4888f36396b3cf0d9fe43a1afbb11458fa416/pubspec.yaml#L7)
- [Reply](https://github.com/flschweiger/reply) `旧版 Dart` - “答复”材料设计案例研究，由 Frederik Schweiger 提供。　[SDK `>=2.2.2 <3.0.0`](https://github.com/flschweiger/reply/blob/4fd9c4a114829cf9eb586f253459aa862c2fadd4/pubspec.yaml#L7)
- [Chillify](https://github.com/KarimElghamry/chillify) `旧版 Dart` - 使用 Provider 和 Bloc 模式制作的精美音乐应用，由 Karim Elghamry 提供。　[SDK `>=2.1.0 <3.0.0`](https://github.com/KarimElghamry/chillify/blob/544a3853169d032f801dcbfeeee51ee924f99589/pubspec.yaml#L17)
- [Timy Messenger](https://github.com/janoodleFTW/timy-messenger) `旧版 Dart` - 群发消息应用程序，重点是组织活动，由 Miguel Beltran 与 Franz Heinfling 提供。　[SDK `>=2.2.2 <3.0.0`](https://github.com/janoodleFTW/timy-messenger/blob/1442eb4a52169fb865f40a50fa1606b9499d6f4d/pubspec.yaml#L15)

## 开发工具

先在单独的分支试运行，检查生成文件的差异。[查看当前工具](../README.md#实用工具)

- [Fontify](https://github.com/westracer/fontify) `已归档` - CLI 工具，用于将 SVG 图标转换为 OTF 字体并生成适用于 Flutter 的类，由 Igor Kharakhordin 创建。　[源码快照](https://github.com/westracer/fontify/tree/4191c0a7c35b97aede4ec9aa70d0480f58a4e781)
- [Dart Code Metrics](https://github.com/dart-code-checker/dart-code-metrics) `已归档` - 附加的代码度量标准检查工具，检查代码度量、反模式，并为 Dart 分析器提供额外的规则，由 Dart Code Checker 团队 创建。　[源码快照](https://github.com/dart-code-checker/dart-code-metrics/tree/9957c2f0997beb89940b659dbeecdb938d7a7a53)
- [Desktop Embedding](https://github.com/google/flutter-desktop-embedding) `已归档` - Google 提供的 Flutter 嵌入 API 的桌面实现。　[源码快照](https://github.com/google/flutter-desktop-embedding/tree/eb3964990cf19629c89ff8cb4a37640c7b3d5601)
