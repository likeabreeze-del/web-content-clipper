# lyon的魔法手套

面向中文知识工作流的 Chrome / Edge 网页剪藏扩展。它把网页正文精准转换为 Markdown，并保存到你的 Obsidian 仓库。

## 功能

- 针对飞书、Bilibili、YouTube、小红书、X / Twitter、微信公众号和 Reddit 提供专用提取。
- 其它网页使用 Defuddle 进行通用正文提取。
- 支持选区剪藏、完整滚动抓取、X thread 和网页高亮。
- 支持 frontmatter、阅读状态、作者、发布日期和自定义属性。
- 支持多个 Obsidian 仓库快速切换。
- 支持 `obsidian://` URI 和 Obsidian Local REST API 两种保存方式。
- REST 模式可将网页图片、飞书登录图片和画板 PNG 保存到本地附件目录。
- 本地优先，不提供云端上传或 AI 改写功能。

## 安装

### Chrome

1. 在仓库右侧的 Releases 中下载 `lyon-magic-glove-*-chrome.zip`。
2. 解压安装包。
3. 打开 `chrome://extensions`。
4. 开启“开发者模式”。
5. 点击“加载已解压的扩展程序”，选择解压后的文件夹。

### Edge

1. 下载并解压 `lyon-magic-glove-*-edge.zip`。
2. 打开 `edge://extensions`。
3. 开启“开发人员模式”。
4. 点击“加载解压缩的扩展”，选择解压后的文件夹。

## Obsidian 保存方式

### Obsidian URI

无需安装额外插件，适合较短的纯文字剪藏。URI 存在长度限制，也无法直接写入二进制图片附件。

### Local REST API

需要安装 Obsidian 社区插件 [Local REST API](https://github.com/coddingtonbear/obsidian-local-rest-api)。它支持长文章、文件存在检查、覆盖写入和本地图片附件。

API Key 仅保存在当前设备的 `chrome.storage.local`，不会通过浏览器账号同步。

## 本地开发

需要 Node.js 20 或 22。

```bash
npm ci
npm run dev
```

常用检查和构建命令：

```bash
npm run compile
npm run build
npm run build:edge
npm run zip
npm run zip:edge
```

构建结果位于 `.output/`。

## 发布

推送与 `package.json` 版本一致的标签会触发 GitHub Actions：

```bash
git tag -a v1.0.0 -m "lyon的魔法手套 1.0.0"
git push origin v1.0.0
```

工作流会自动检查、构建 Chrome/Edge 安装包并创建 GitHub Release。

## 项目边界

本项目只负责准确提取、格式转换、预览编辑和本地保存，不执行 AI 摘要、改写或自动语义分类。

## 来源与授权

本项目基于 [AidenXu-1/ZJ-clipper](https://github.com/AidenXu-1/ZJ-clipper) `df271c8` 版本制作，经原作者授权进行品牌和界面定制。核心站点适配与保存逻辑保持与该上游版本一致。

详细说明见 [NOTICE.md](NOTICE.md)。原作者版权声明保留在 [LICENSE](LICENSE) 中。
