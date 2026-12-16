# TypeScript 类型

## 类型声明

``` typescript
let name: string = "Alice";
```

## 类型推断

``` typescript
let name = "Alice"; // 推断为String
```

## 类型别名

``` typescript
type StringOrNumber = string | number;
let value: StringOrNumber = 42;
```

## 枚举

``` typescript
enum Direction {
    Up,
    Down,
    Left,
    Right,
}

let dir: Direction = Direction.Up;
```

## 元组

``` typescript
let point: [number, number] = [10, 20];
```

## 类型守卫？

```typescript
function printId(id: string | number) {
  if (typeof id === "string") {
    console.log(id.toUpperCase());
  } else {
    console.log(id.toFixed(2));
  }
}
```