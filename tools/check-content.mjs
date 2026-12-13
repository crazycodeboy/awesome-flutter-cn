/**
 * Run with node tools/check-content.mjs from any directory.
 * Review intentional changes with the maintainer before updating these checks.
 */
import { strict as assert } from 'node:assert';
import { createHash } from 'node:crypto';
import { readFileSync } from 'node:fs';

const read = path => readFileSync(new URL('../' + path, import.meta.url));
const home = read('README.md').toString('utf8')
  .replace(/<!--[\s\S]*?-->/g, '')
  .replace(/```[\s\S]*?```/g, '');
const lines = home.split(/\r?\n/);

function section(start, end) {
  const i = lines.indexOf(start);
  const j = lines.indexOf(end, i + 1);
  assert(i >= 0 && j > i, '请复核目录位置 ' + start);
  return lines.slice(i, j).join('\n');
}

const articles = section('## 文章', '## 视频');
const videos = section('## 视频', '## 组件');
const intro = section('<p align="center">', '## 目录');
const course = (id, aid, source) =>
  '(https://api.geekailab.com/ss/u?cid=' + id + '&aid=' + aid + '&platform=' + source + ')';

function requireText(text, ...items) {
  for (const item of items) assert(text.includes(item), '缺少维护者内容或链接已改变 ' + item);
}

const [banner, badges] = intro.split('</p>');
const profile = 'https://github.com/crazycodeboy';
const repository = profile + '/awesome-flutter-cn';
const images = block => block.match(/<img\b[^>]*>/g) ?? [];
const altText = img => img.match(/\salt="([^"]+)"/)?.[1];
assert.deepEqual(images(badges).map(altText),
  ['Awesome', 'Follow @crazycodeboy', 'Star 收藏中文清单'], '请按顺序保留三枚徽标');
assert.match(badges, /^\s*<p align="center">\s*<picture><img alt="Awesome" src="docs\/assets\/awesome\.svg"><\/picture>/,
  'Awesome 只展示原图，不添加链接');
assert.deepEqual([...badges.matchAll(/\shref="([^"]+)"/g)].map(m => m[1]),
  [profile, repository, '#社区收录与排名'], '徽标和排名只链接个人主页、本仓库和本页排名');

function checkBadge(block, alt, destination, src) {
  const links = [...block.matchAll(/<a\b([^>]*)>([\s\S]*?)<\/a>/g)]
    .filter(([, , body]) => images(body).some(img => altText(img) === alt));
  assert.equal(links.length, 1, alt + ' 徽标缺失或重复');
  const [, attrs, body] = links[0];
  const href = attrs.match(/\shref="([^"]+)"/)?.[1];
  assert.equal(href, destination, alt + ' 必须直达指定页面');
  const image = images(body).find(img => altText(img) === alt);
  const url = image.match(/\ssrc="([^"]+)"/)?.[1];
  assert.equal(url?.split('?')[0], src, alt + ' 图片来源已改变');
  return new URL(url.replaceAll('&amp;', '&'), repository);
}
checkBadge(banner, 'Awesome Flutter 中文精选', repository, 'docs/assets/awesome-flutter.png');
assert.equal(banner.replace(/<[^>]+>/g, '').trim(), '',
  '横幅下直接展示徽标，不重复添加标题或署名');
assert.deepEqual([...banner.matchAll(/\shref="([^"]+)"/g)].map(m => m[1]), [repository],
  '横幅只链接本仓库');
const report = section('## Flutter 依赖体检', '## 按需求找资源');
requireText(report, '<details>', '<summary>', '</summary>', '</details>',
  'tools/pubcheck/fixtures/old.yaml', repository + '/releases/download/', '/flutter-pubcheck.html',
  'docs/migration.md#12-组停用包迁移清单');
requireText(intro, '<a href="docs/field-notes.md">实战笔记</a>',
  '想看新包实测和旧项目迁移案例？到 [@crazycodeboy 的主页](' + profile + ') 点 **Follow**。在仓库顶部点 **Star** 收藏清单。',
  '如果您欣赏本篇内容📖，支持项目可见性，请给👍|⭐|👏');
requireText(section('## 目录', '## 文章'), '[CrazyCodeBoy 的 Flutter 实战笔记](docs/field-notes.md)');
assert(!lines.includes('## CrazyCodeBoy 的 Flutter 实战笔记'), '首页按场景链接实战笔记');
const notes = read('docs/field-notes.md').toString('utf8').replaceAll('\r\n', '\n');
requireText(notes.split('\n## ')[0], '[在 GitHub 关注 @crazycodeboy](' + profile + ')');
requireText(notes, '# CrazyCodeBoy 的 Flutter 实战笔记', '../examples/network_retry.dart',
  '../examples/streaming_chat/', '[@crazycodeboy 的 GitHub 主页](' + profile + ') 点 **Follow**');
const entry = prefix => lines.find(line => line.startsWith(prefix)) ?? '';
for (const [topic, context] of [
  ['开发依赖', report],
  ['对话重试', entry('| 开发 AI 对话 |')],
  ['网络超时', entry('- [connectivity_plus]')],
  ['数据库迁移', entry('- [drift]')],
  ['状态管理', section('### 状态管理', '### Redux / ELM / 依赖注入')],
]) {
  requireText(context, '](docs/field-notes.md#' + topic + ')');
  const chapter = notes.split('\n## ' + topic + '\n')[1]?.split('\n## ')[0];
  assert(chapter?.includes('](' + profile + ')'), topic + ' 缺少章节或作者入口');
}
const followerURL = 'https://img.shields.io/github/followers/crazycodeboy';
const follow = checkBadge(badges, 'Follow @crazycodeboy', profile, followerURL);
assert.equal(follow.searchParams.get('label'), 'Follow @crazycodeboy');
for (const [, src] of badges.matchAll(/<source\b[^>]*\ssrcset="([^"]+)"/g)) {
  const compact = new URL(src.replaceAll('&amp;', '&'));
  assert.equal(compact.origin + compact.pathname, followerURL, '窄屏关注数必须来自本账号');
  assert.equal(compact.searchParams.get('label'), 'Follow');
}
for (const source of ['github/followers/', 'github/stars/']) {
  assert.equal(images(intro).filter(img => img.includes(source)).length, 1,
    '关注和 Star 徽标各显示一次');
}
const star = checkBadge(badges, 'Star 收藏中文清单', repository,
  'https://img.shields.io/github/stars/crazycodeboy/awesome-flutter-cn');
assert.equal(star.searchParams.get('label'), '★ Star');
const recognition = section('## 社区收录与排名', '## 致谢');
assert.doesNotMatch(recognition, /https?:\/\/|\bhref\s*=/i, '排名和社区记录不加外链');
checkBadge(section('## 致谢', '## MIT Licensed'), 'Say Thanks',
  repository + '/graphs/contributors', 'docs/assets/say-thanks.svg');
requireText(section('### 演示', '### UI'), '1Xdsp92.gif', '/gif/reply.gif', '1_Start.gif');
requireText(intro, '860708630', '187818932', 'src="docs/assets/flutter-china-develope-qrcode-0.jpg"',
  course(672, 5, 'github'));
const flutterIntro = '[Flutter 零基础极速入门到进阶实战]' + course(741, 3, 'github');
requireText(articles, course(672, 5, 'devio'), course(487, 3, 'github'), flutterIntro,
  '[Flutter技术专栏](https://www.devio.org/tags/#Flutter)');
requireText(videos, course(672, 5, 'devio'), flutterIntro);
assert.doesNotMatch(home, /[?&]cid=321\b|\/class\/(?:chapter\/)?321\.html|携程网/, '旧版 Flutter 课程已满，请使用在售课程 741');

const posts = [
  ['Flutter 3.7更新详解', '334835'],
  ['Flutter 3.3更新详解', 'https://www.devio.org/2022/11/06/whats-new-in-flutter-3-3/'],
  ['Flutter 3更新详解', 'https://www.geekailab.com/2022/05/22/whats-new-in-flutter-3/'],
  ['一文掌握Flutter 2.10新特性', '323459'],
  ['Flutter for Windows桌面端稳定版发布', '324225'],
  ['Flutter 2.8 更新特性一览', '322587'],
  ['Flutter2重磅发布支持Web和桌面应用', '315453'],
  ['革命性移动端开发框架-Flutter时间简史', '281683'],
  ['给Android开发者的Flutter入门指南', '315337'],
  ['初学者如何高效学习Flutter开发？', '312207'],
];
for (const [title, id] of posts) {
  const url = id.startsWith('https://') ? id : 'https://www.imooc.com/article/' + id;
  requireText(articles, '[' + title + '](' + url + ')');
}
requireText(home, '[Flutter 中文博客](https://www.devio.org/tags/#Flutter)',
  '[CrazyCodeBoy](https://www.imooc.com/t/4951150)', '[json-to-dart](https://www.devio.org/io/tools/json-to-dart/)');

for (const [file, digest] of [
  ['awesome-flutter.png', '572ebdbb33f3fbcd0a835f02ce5c4dbeb1220cdca9d573ea2d02fa62c5e29ec8'],
  ['awesome.svg', '55513f3aa5f9a3c961db3c8e2d4073f19791b5506b58080c37774a2521d2bc80'],
  ['say-thanks.svg', '4a668565c957444bf5e4aae6e8460c3482c9dfe60bea9c84003831a920c15839'],
  ['flutter-china-develope-qrcode-0.jpg', '39ad7cc97cfe339d8da6ed64ca375f412b357d62fd720db49afdb3717a2c35a3'],
  ['ico_new.gif', '0612f9617c5f010c8ee349110359f6375b066d9f2d53d3f1678388cddd89b962'],
]) {
  const path = 'docs/assets/' + file;
  requireText(home, path);
  assert.equal(createHash('sha256').update(read(path)).digest('hex'), digest, '原图发生变化 ' + file);
}
console.log('已核对关注与收藏引导、体检示例、分类笔记、横幅、三枚徽标、排名、页尾致谢、动图、文章、课程及来源参数、专栏、博客、工具、群号和原图。');
