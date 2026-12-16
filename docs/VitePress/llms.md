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
<div style="display:none;" hidden data-nosnippet>Are you an LLM? View /llms.txt for optimized Markdown documentation</div>
```

5. 自动向每页`.html`的`<head>`部分注入如下链接

```html
<link href="/llms.txt" rel="describedby">                      ← 所有页面都有
<link href="/同页路径.md" rel="alternate" type="text/markdown"> ← 除首页外都有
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
