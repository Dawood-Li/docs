# TypeScript 类

## 接口

``` typescript
interface Person {
    name: string;
    age: number;
    greet(): void;
}

class Student implements Person {
    constructor(public name: string, public age: number) {}

    greet() {
        console.log(`Hello, my name is ${this.name}`);
    }
}
```

## 访问权限

``` typescript
class Person {
  private name: string;
  protected age: number;
  public constructor(name: string, age: number) {
    this.name = name;
    this.age = age;
  }
}
```

## 抽象类
``` typescript
abstract class Animal {
    abstract makeSound(): void;
}

class Dog extends Animal {
    makeSound() {
        console.log("Woof!");
    }
}
```

## 泛型
``` typescript
function identity<T>(value: T): T {
  return value;
}

let num = identity<number>(42);
```
