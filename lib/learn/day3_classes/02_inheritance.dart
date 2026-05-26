// ═══════════════════════════════════════════════════════════════
// 概念: 继承 & 多态
// ═══════════════════════════════════════════════════════════════
//
// Dart 继承与 Java 非常相似
// 但有一些细微差异
//
// ═══════════════════════════════════════════════════════════════

// ─────────────────────────────────────────────────────────
// 1. 基本继承 (extends)
// ─────────────────────────────────────────────────────────
// 与 Java 完全相同

class Animal {
  String name;
  int age;

  Animal(this.name, this.age);

  void speak() {
    print('$name 发出声音');
  }

  void introduce() {
    print('我是$name，今年$age岁');
  }
}

class Dog extends Animal {
  String breed;  // 品种

  // 调用父类构造函数
  Dog(String name, int age, this.breed) : super(name, age);

  // 重写方法
  @override
  void speak() {
    print('$name 汪汪叫');
  }

  // 新增方法
  void fetch() {
    print('$name 去捡球');
  }
}

class Cat extends Animal {
  bool isIndoor;  // 是否室内猫

  Cat(String name, int age, this.isIndoor) : super(name, age);

  @override
  void speak() {
    print('$name 喵喵叫');
  }

  void scratch() {
    print('$name 在磨爪子');
  }
}

// ─────────────────────────────────────────────────────────
// 2. 抽象类 (abstract)
// ─────────────────────────────────────────────────────────
// 与 Java 相同，不能实例化

abstract class Shape {
  String name;

  Shape(this.name);

  // 抽象方法 (没有实现)
  double area();
  double perimeter();

  // 具体方法
  void describe() {
    print('$name: 面积=${area()}, 周长=${perimeter()}');
  }
}

class Circle extends Shape {
  double radius;

  Circle(this.radius) : super('圆形');

  @override
  double area() => 3.14159 * radius * radius;

  @override
  double perimeter() => 2 * 3.14159 * radius;
}

class Rectangle extends Shape {
  double width;
  double height;

  Rectangle(this.width, this.height) : super('矩形');

  @override
  double area() => width * height;

  @override
  double perimeter() => 2 * (width + height);
}

// ─────────────────────────────────────────────────────────
// 3. 接口 (implements)
// ─────────────────────────────────────────────────────────
// Dart 没有 interface 关键字
// 所有类都可以被 implements

abstract class Drawable {
  void draw();
}

abstract class Resizable {
  void resize(double factor);
}

// 实现多个接口
class Widget implements Drawable, Resizable {
  String name;
  double size;

  Widget(this.name, this.size);

  @override
  void draw() {
    print('绘制 $name (大小: $size)');
  }

  @override
  void resize(double factor) {
    size *= factor;
    print('$name 调整大小为 $size');
  }
}

// ─────────────────────────────────────────────────────────
// 4. 多态 (Polymorphism)
// ─────────────────────────────────────────────────────────

void makeAnimalSpeak(Animal animal) {
  animal.speak();  // 根据实际类型调用不同方法
}

void drawShape(Shape shape) {
  shape.describe();  // 根据实际类型调用不同实现
}

// ─────────────────────────────────────────────────────────
// 5. 类型检查与转换
// ─────────────────────────────────────────────────────────

void checkType(Object obj) {
  // 类型检查 (类似 Java instanceof)
  if (obj is Dog) {
    print('这是一只狗: ${obj.name}');
    obj.fetch();  // 自动提升为 Dog 类型
  } else if (obj is Cat) {
    print('这是一只猫: ${obj.name}');
    obj.scratch();
  } else {
    print('未知类型');
  }

  // 类型转换
  // var dog = obj as Dog;  // 如果不是 Dog 会抛异常
}

// ─────────────────────────────────────────────────────────
// 6. super 关键字
// ─────────────────────────────────────────────────────────

class Vehicle {
  String brand;

  Vehicle(this.brand);

  void start() {
    print('$brand 启动');
  }
}

class Car extends Vehicle {
  int doors;

  Car(String brand, this.doors) : super(brand);

  @override
  void start() {
    super.start();  // 调用父类方法
    print('汽车启动，有$doors个门');
  }
}

void main() {
  // ─────────────────────────────────────────────────────────
  // 7. 使用示例
  // ─────────────────────────────────────────────────────────

  // 继承
  var dog = Dog('旺财', 3, '金毛');
  var cat = Cat('咪咪', 2, true);

  dog.introduce();  // 继承自 Animal
  dog.speak();      // 重写后的方法
  dog.fetch();      // Dog 特有方法

  cat.introduce();
  cat.speak();
  cat.scratch();

  // 多态
  print('\n--- 多态演示 ---');
  makeAnimalSpeak(dog);  // 旺财 汪汪叫
  makeAnimalSpeak(cat);  // 咪咪 喵喵叫

  // 抽象类
  print('\n--- 抽象类演示 ---');
  var circle = Circle(5);
  var rect = Rectangle(4, 6);

  drawShape(circle);  // 圆形: 面积=78.53975, 周长=31.4159
  drawShape(rect);    // 矩形: 面积=24.0, 周长=20.0

  // 接口
  print('\n--- 接口演示 ---');
  var widget = Widget('按钮', 100);
  widget.draw();
  widget.resize(1.5);

  // 类型检查
  print('\n--- 类型检查 ---');
  checkType(dog);
  checkType(cat);

  // super 调用
  print('\n--- super 调用 ---');
  var car = Car('丰田', 4);
  car.start();

  // ─────────────────────────────────────────────────────────
  // 练习
  // ─────────────────────────────────────────────────────────
  // 1. 创建一个 Animal 类层次结构:
  //    - 抽象类 Animal: name, speak(), move()
  //    - Bird extends Animal: fly()
  //    - Fish extends Animal: swim()
  //
  // 2. 创建一个 Payment 接口:
  //    - 方法: pay(double amount)
  //    - 实现: CreditCard, Alipay, WechatPay
  //
  // 3. 创建一个 Vehicle 类层次结构:
  //    - 抽象类 Vehicle: brand, start(), stop()
  //    - Car extends Vehicle: doors 属性
  //    - Motorcycle extends Vehicle: hasSidecar 属性

  // 你的代码写在这里:

}
