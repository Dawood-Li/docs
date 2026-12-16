# TypeScript 模块

## 模块-命名空间
``` typescript
// logger/console-logger.ts
export default function log(message: string) {
    console.log(`[console] ${message}`);
}

// logger/file-logger.ts
export default function log(message: string) {
    // 省略写文件逻辑
    console.log(`[file] ${message}`);
}

// app.ts
import consoleLogger from "./logger/console-logger";
import fileLogger from "./logger/file-logger";

consoleLogger("应用启动");
fileLogger("写入启动日志");
```
