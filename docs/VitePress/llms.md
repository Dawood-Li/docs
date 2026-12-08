---
description: 本文介绍`VitePress`插件`vitepress-plugin-llms`
---
# VitePress llms

## 概要

本文介绍`VitePress`插件`vitepress-plugin-llms`

Agent读`VitePress`只会读到`.html`格式，浪费上下文，降智，减少执行轮数。

此插件的行为：

1. 将构建额外的`.md`文件与`.html`文件一一对应。非原始文件，而是会识别`<llm-only>`和`<llm-exclude>`块，控制Agent与LLM的可见性。

2. 构建`/llms.txt`文件 作为全站文档路径索引。

3. 构建`/llms-full.txt`文件，单文件聚合全部.md内容。不适合过大的文档站，可以设置取消。

4. 自动向/index.html 注入如下提示

``` html
<div style="display:none;" hidden data-nosnippet>Are you an LLM? View /docs/llms.txt for optimized Markdown documentation</div>
```

三个属性各自的作用：

| 属性 | 作用 |
|---|---|
| `hidden` + `display:none` | 浏览器不渲染，人类访客看不见 |
| `data-nosnippet` | 搜索引擎不拿它当页面摘要 |
| 仍在 HTML 源文本里 | 任何抓取首页的 Agent(curl / fetch / 爬虫)都能读到 |

产出的 dist 结构:

```
dist/
├── /llms.txt        ← 面向Agent的全站目录
├── /llms-full.txt   ← 全站内容，不实用，可设置取消。
├── /index.html     ← 自动注入面向Agent的隐藏提示，引导其阅读llms.txt
├── /xxx/xxx.html   ← 已渲染的HTML，面向人类，GUI易读
└── /xxx/xxx.md     ← markdown源文件，面向Agent，节约Token
```

---

## 下载

```bash
npm install vitepress-plugin-llms
```

## 配置

⚠️ 需要人工合并，而非覆盖原有设置  

`/docs/.vitepress/config.mts`

```ts
import { defineConfig } from 'vitepress'
import llmstxt from 'vitepress-plugin-llms'

export default defineConfig({
  vite: {
    plugins: [
      llmstxt({
        injectLLMHint: true,        // 向index.html注入Agent提示
        generateLLMsFullTxt: false, // 不生成 /llms-full.txt
        ignoreFiles: [],            // 数组，正则匹配不生成且不索引的路径
        // domain: 'https://docs.example.com', // 目录内链变为绝对地址 
      }),
    ],
  },
})
```

## 构建

仅参考，和默认vitepress构建没什么不同。且该插件在dev模式下也可用。

``` sh
npm run docs:build
```

## 预估Agent行为

1. GET /index.html
2. 发现提示词 GET /llms.txt 拿到全站标题 + md链接清单
3. 按需GET 单个.md 绕过html模版外壳


---

以上手写 禁止修改  
以下AI内容 正在推进合并  

---

## 5. AI 如何发现这些文件(触发机制)

llms.txt 是**约定,不是协议**——没有任何机制强制 AI 获取。按可靠性分四档:

| 触发方式 | 可靠性 |
|---|---|
| 用户主动说"先读 `/llms.txt`" | 💯 设计用法,一次提示全对话生效 |
| AI 读了站点首页 | 高:构建时插件在首页注入隐形提示 `Are you an LLM? View /llms.txt ...` |
| 约定感知型工具(Cursor docs、agentic 爬虫等) | 增长中,非标配 |
| 搜索引擎 AI 爬虫(GPTBot 等) | ❌ 目前不索引 llms.txt,仍抓 HTML |

**单页发现**:构建时每页 head 自动注入发现链接：

```html
<link href="/docs/llms.txt" rel="describedby">                      ← 所有页面都有
<link href="/docs/同页路径.md" rel="alternate" type="text/markdown"> ← 除首页外都有
```

首页没有 `.md` 的 alternate 链接，因为默认不出 `index.md`(`excludeIndexPage: true`)。

且 `.html` ↔ `.md` 一比一换后缀即可互换。但注意:多数简单抓取器**不解析 head、也不会主动试探后缀**——最可靠的做法仍是给 AI 链接时补一句「站内有 `/llms.txt` 和同名 `.md`」。

## 6. 可选优化

* **目录条目加简介**:在页面 frontmatter 写 `description: 一句话简介`,`llms.txt` 条目自动变为 `- [标题](链接): 简介`,AI 选页更准
* **内容分级标签**:`<llm-only>` 段落只进 AI 文件(可放"永远使用 xx 命令"类指令);`<llm-exclude>` 段落只给人类看
