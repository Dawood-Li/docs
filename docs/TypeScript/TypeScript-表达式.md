# TypeScript 表达式

## 可选链
``` typescript
// 如果 address 存在则输出 city，否则返回 undefined
let user = { name: "Alice", address: { city: "Wonderland" } };
console.log(user?.address?.city);

// 如果 value 为 null 或 undefined，则返回 "default"
let value = null;
console.log(value ?? "default");
```
