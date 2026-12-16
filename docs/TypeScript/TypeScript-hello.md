# TypeScript Hello

## 环境准备

``` sh
npm init -y
npm install --save-dev typescript tsx @types/node
```

## hello world示例

`hello.ts`

``` typescript
const str:string = 'hello world'
console.log(str)
```

## 类型检查

``` sh
npx tsc --noEmit hello.ts
```

## 运行

``` sh
npx tsx hello.ts
```
