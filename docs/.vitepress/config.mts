import { defineConfig } from 'vitepress'
import llmstxt from 'vitepress-plugin-llms'

// https://vitepress.dev/reference/site-config
export default defineConfig({
  title: "DawoodLi's Docs",
  base: '/',
  // description: "DawoodLi's Public Documentations",
  themeConfig: {
    // https://vitepress.dev/reference/default-theme-config
    // nav: [
    //      { text: 'Home', link: '/' },
    //      { text: 'Examples', link: '/markdown-examples' }
    // ],

    nav: ['VitePress', 'TypeScript']
        .map(item => ({ text: item, link: '/' + item })),

    // sidebar: [
    //   {
    //     text: 'Examples',
    //     items: [
    //       { text: 'Markdown Examples', link: '/markdown-examples' },
    //       { text: 'Runtime API Examples', link: '/api-examples' }
    //     ]
    //   }
    // ],

    socialLinks: [
      // { icon: 'github', link: 'https://github.com/vuejs/vitepress' }
      { icon: 'github', link: 'https://github.com/Dawood-Li' }
    ]
  },
  vite: {
    plugins: [
      llmstxt({
        generateLLMsFullTxt: false, // 不生成 /llms-full.txt
        injectLLMHint: true,        // 向index.html注入Agent提示
        ignoreFiles: [],            // 数组，正则匹配不生成且不索引的路径
        // domain: 'https://docs.example.com', // 目录内链变为绝对地址 
      }),
    ],
  },
})
