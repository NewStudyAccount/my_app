// ═══════════════════════════════════════════════════════════════
// 概念: Mixin (混入)
// ═══════════════════════════════════════════════════════════════
//
// Mixin 是 Dart 特有的代码复用机制
// Java 没有直接对应，但类似多重继承
//
// 用途: 在不使用继承的情况下，为类添加功能
//
// ═══════════════════════════════════════════════════════════════

// ─────────────────────────────────────────────────────────
// 1. 基本 Mixin 定义
// ─────────────────────────────────────────────────────────
// 使用 mixin 关键字 (不是 class)

mixin Flyable {
  void fly() {
    print('飞行中...');
  }

  void land() {
    print('着陆');
  }
}

mixin Swimmable {
  void swim() {
    print('游泳中...');
  }

  void dive() {
    print('潜水');
  }
}

mixin Runnable {
  void run() {
    print('奔跑中...');
  }
}

// ─────────────────────────────────────────────────────────
// 2. 使用 Mixin (with 关键字)
// ─────────────────────────────────────────────────────────

class Bird with Flyable, Runnable {
  String name;

  Bird(this.name);

  void describe() {
    print('$name 是一只鸟');
  }
}

class Duck with Flyable, Swimmable {
  String name;

  Duck(this.name);

  void describe() {
    print('$name 是一只鸭子');
  }
}

class SuperHero with Flyable, Runnable, Swimmable {
  String name;

  SuperHero(this.name);

  void describe() {
    print('$name 是超级英雄');
  }
}

// ─────────────────────────────────────────────────────────
// 3. Mixin with 限制 (on 关键字)
// ─────────────────────────────────────────────────────────
// 限制 mixin 只能用于特定类的子类

mixin FlyableOnAnimal on Animal {
  void fly() {
    print('$name 飞行中...');
  }
}

mixin SwimmableOnAnimal on Animal {
  void swim() {
    print('$name 游泳中...');
  }
}

class Animal {
  String name;

  Animal(this.name);
}

// 正确: Eagle 是 Animal 的子类
class Eagle extends Animal with FlyableOnAnimal {
  Eagle(String name) : super(name);
}

// 错误: 不能用于非 Animal 子类
// class Airplane with FlyableOnAnimal { }  // ❌ 编译错误

// ─────────────────────────────────────────────────────────
// 4. 多个 Mixin 冲突解决
// ─────────────────────────────────────────────────────────

mixin A {
  void method() {
    print('A.method');
  }
}

mixin B {
  void method() {
    print('B.method');
  }
}

// 最后一个 mixin 的方法会覆盖前面的
class C with A, B {
  // B.method 会覆盖 A.method
}

// 重写方法
class D with A, B {
  @override
  void method() {
    super.method();  // 调用 B.method
    print('D.method');
  }
}

// ─────────────────────────────────────────────────────────
// 5. 实际应用: Flutter Widget 中的 Mixin
// ─────────────────────────────────────────────────────────
// Flutter 大量使用 mixin

// 模拟 Flutter 的 SingleTickerProviderStateMixin
mixin LoggingMixin {
  void log(String message) {
    print('[${runtimeType}] $message');
  }
}

mixin ValidationMixin {
  bool isValidEmail(String email) {
    return email.contains('@') && email.contains('.');
  }

  bool isValidPassword(String password) {
    return password.length >= 8;
  }
}

class UserService with LoggingMixin, ValidationMixin {
  void register(String email, String password) {
    log('尝试注册: $email');

    if (!isValidEmail(email)) {
      log('邮箱格式无效');
      return;
    }

    if (!isValidPassword(password)) {
      log('密码太短');
      return;
    }

    log('注册成功');
  }
}

// ─────────────────────────────────────────────────────────
// 6. Mixin 与继承的对比
// ─────────────────────────────────────────────────────────

/*
┌─────────────────────────────────────────────────────────────┐
│   继承 (extends)              Mixin (with)                   │
├─────────────────────────────────────────────────────────────┤
│   class Dog extends Animal    class Dog with Runnable        │
│                                                             │
│   - "is-a" 关系               - "has-a" 能力                 │
│   - 单继承                    - 可以多个 mixin               │
│   - 强耦合                    - 松耦合                       │
│   - 共享状态和行为             - 主要共享行为                  │
│                                                             │
│   示例:                       示例:                          │
│   Dog is Animal               Dog has Running ability        │
│                                                             │
└─────────────────────────────────────────────────────────────┘
*/

void main() {
  // ─────────────────────────────────────────────────────────
  // 7. 使用示例
  // ─────────────────────────────────────────────────────────

  // 基本 Mixin
  var bird = Bird('小鸟');
  bird.describe();
  bird.fly();
  bird.run();

  // 多个 Mixin
  var duck = Duck('唐老鸭');
  duck.describe();
  duck.fly();
  duck.swim();

  // 超级英雄
  var hero = SuperHero('超人');
  hero.describe();
  hero.fly();
  hero.run();
  hero.swim();

  // Mixin 限制
  var eagle = Eagle('老鹰');
  eagle.fly();

  // 冲突解决
  print('\n--- 冲突解决 ---');
  var c = C();
  c.method();  // B.method (最后的 mixin 优先)

  var d = D();
  d.method();  // B.method, 然后 D.method

  // 实际应用
  print('\n--- 实际应用 ---');
  var service = UserService();
  service.register('alice@example.com', 'password123');
  service.register('invalid-email', '123');

  // ─────────────────────────────────────────────────────────
  // 练习
  // ─────────────────────────────────────────────────────────
  // 1. 创建以下 Mixin:
  //    - Printable: printInfo()
  //    - Serializable: toJson(), fromJson()
  //    - Cacheable: cache(), clearCache()
  //
  // 2. 创建一个 Product 类，使用这些 Mixin:
  //    - 属性: name, price, description
  //    - 使用 Printable 打印产品信息
  //    - 使用 Serializable 序列化
  //    - 使用 Cacheable 缓存
  //
  // 3. 创建一个 Logger Mixin:
  //    - 方法: logInfo(), logWarning(), logError()
  //    - 使用 on 限制只能用于 BaseService 子类
  //    - 创建 UserService 和 ProductService 使用它

  // 你的代码写在这里:

}
