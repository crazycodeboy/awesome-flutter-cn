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
const intro = section('# Awesome Flutter 中文精选', '## 目录');
const course = (id, aid, source) =>
  '(https://api.geekailab.com/ss/u?cid=' + id + '&aid=' + aid + '&platform=' + source + ')';

function requireText(text, ...items) {
  for (const item of items) assert(text.includes(item), '缺少维护者内容或链接已改变 ' + item);
}

requireText(intro, '860708630', '187818932', 'src="docs/assets/flutter-china-develope-qrcode-0.jpg"',
  course(672, 5, 'github'));
requireText(articles, course(672, 5, 'devio'), course(487, 3, 'github'), course(321, 3, 'github'),
  '[Flutter技术专栏](https://www.devio.org/tags/#Flutter)');
requireText(videos, course(672, 5, 'devio'), course(321, 3, 'github'));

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
  ['flutter-china-develope-qrcode-0.jpg', '39ad7cc97cfe339d8da6ed64ca375f412b357d62fd720db49afdb3717a2c35a3'],
  ['ico_new.gif', '0612f9617c5f010c8ee349110359f6375b066d9f2d53d3f1678388cddd89b962'],
]) {
  const path = 'docs/assets/' + file;
  requireText(home, path);
  assert.equal(createHash('sha256').update(read(path)).digest('hex'), digest, '原图发生变化 ' + file);
}
console.log('已核对文章、课程的各处展示与来源参数、专栏、博客、工具、群号和原图。');
