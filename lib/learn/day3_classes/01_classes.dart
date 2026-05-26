// ═══════════════════════════════════════════════════════════════
// 概念: 类 & 构造函数
// ═══════════════════════════════════════════════════════════════
//
// Dart 类与 Java 非常相似
// 但构造函数更灵活
//
// ═══════════════════════════════════════════════════════════════

// ─────────────────────────────────────────────────────────
// 1. 基本类定义
// ─────────────────────────────────────────────────────────
// 与 Java 完全相同

class Person {
  // 属性 (字段)
  String name;
  int age;

  // 构造函数
  Person(this.name, this.age);

  // 方法
  void introduce() {
    print('我叫$name，今年$age岁');
  }
}

// ─────────────────────────────────────────────────────────
// 2. 命名构造函数 (Named Constructors)
// ─────────────────────────────────────────────────────────
// Java 没有这个特性，需要通过静态工厂方法实现

class User {
  String name;
  int age;
  String email;

  // 主构造函数
  User(this.name, this.age, this.email);

  // 命名构造函数: 从 Map 创建
  User.fromMap(Map<String, dynamic> map)
      : name = map['name'] ?? '',
        age = map['age'] ?? 0,
        email = map['email'] ?? '';

  // 命名构造函数: 创建匿名用户
  User.anonymous()
      : name = 'Anonymous',
        age = 0,
        email = '';

  // 命名构造函数: 复制用户
  User.copy(User other)
      : name = other.name,
        age = other.age,
        email = other.email;
}

// ─────────────────────────────────────────────────────────
// 3. 初始化列表 (Initializer List)
// ─────────────────────────────────────────────────────────
// 在构造函数体执行前初始化字段

class Point {
  final double x;
  final double y;

  // 初始化列表
  Point(this.x, this.y);

  // 带验证的初始化列表
  Point.fromMap(Map<String, dynamic> map)
      : x = (map['x'] as num).toDouble(),
        y = (map['y'] as num).toDouble() {
    print('Point created: ($x, $y)');
  }
}

// ─────────────────────────────────────────────────────────
// 4. 重定向构造函数 (Redirecting Constructors)
// ─────────────────────────────────────────────────────────

class Color {
  int red;
  int green;
  int blue;

  Color(this.red, this.green, this.blue);

  // 重定向到主构造函数
  Color.fromHex(String hex)
      : this(
          int.parse(hex.substring(0, 2), radix: 16),
          int.parse(hex.substring(2, 4), radix: 16),
          int.parse(hex.substring(4, 6), radix: 16),
        );
}

// ─────────────────────────────────────────────────────────
// 5. 常量构造函数 (const Constructors)
// ─────────────────────────────────────────────────────────
// 创建编译时常量对象

class ImmutablePoint {
  final double x;
  final double y;

  const ImmutablePoint(this.x, this.y);
}

// ─────────────────────────────────────────────────────────
// 6. 工厂构造函数 (Factory Constructors)
// ─────────────────────────────────────────────────────────
// 可以返回子类实例或缓存实例

class Logger {
  final String name;

  // 缓存实例
  static final Map<String, Logger> _cache = {};

  // 工厂构造函数
  factory Logger(String name) {
    return _cache.putIfAbsent(name, () => Logger._internal(name));
  }

  // 私有命名构造函数
  Logger._internal(this.name);
}

// ─────────────────────────────────────────────────────────
// 7. Getter 和 Setter
// ─────────────────────────────────────────────────────────
// 与 Java 类似，但语法更简洁

class Temperature {
  double _celsius;  // 私有字段 (下划线前缀)

  Temperature(this._celsius);

  // Getter
  double get fahrenheit => _celsius * 9 / 5 + 32;

  // Setter
  set fahrenheit(double value) {
    _celsius = (value - 32) * 5 / 9;
  }

  // 只读属性
  String get description {
    if (_celsius < 0) return '寒冷';
    if (_celsius < 20) return '凉爽';
    if (_celsius < 30) return '温暖';
    return '炎热';
  }
}

void main() {
  // ─────────────────────────────────────────────────────────
  // 8. 使用示例
  // ─────────────────────────────────────────────────────────

  // 基本类
  var person = Person('Alice', 25);
  person.introduce();  // 我叫Alice，今年25岁

  // 命名构造函数
  var user1 = User('Bob', 30, 'bob@example.com');
  var user2 = User.fromMap({'name': 'Charlie', 'age': 25});
  var user3 = User.anonymous();
  var user4 = User.copy(user1);

  print('User1: ${user1.name}');
  print('User2: ${user2.name}');
  print('User3: ${user3.name}');
  print('User4: ${user4.name}');

  // 常量构造函数
  const p1 = ImmutablePoint(0, 0);
  const p2 = ImmutablePoint(0, 0);
  print('Same object: ${identical(p1, p2)}');  // true

  // 工厂构造函数 (缓存)
  var logger1 = Logger('DB');
  var logger2 = Logger('DB');
  print('Same logger: ${identical(logger1, logger2)}');  // true

  // Getter 和 Setter
  var temp = Temperature(25);
  print('Celsius: ${temp._celsius}');
  print('Fahrenheit: ${temp.fahrenheit}');
  print('Description: ${temp.description}');

  temp.fahrenheit = 100;
  print('Celsius after set: ${temp._celsius}');

  // ─────────────────────────────────────────────────────────
  // 练习
  // ─────────────────────────────────────────────────────────
  // 1. 创建一个 Rectangle 类:
  //    - 属性: width, height (double)
  //    - 构造函数: Rectangle(this.width, this.height)
  //    - 命名构造函数: Rectangle.square(double size) 创建正方形
  //    - Getter: area (计算面积)
  //    - Getter: perimeter (计算周长)
  //
  // 2. 创建一个 BankAccount 类:
  //    - 属性: owner (String), _balance (double, 私有)
  //    - 构造函数: BankAccount(this.owner, this._balance)
  //    - 命名构造函数: BankAccount.empty(String owner) 余额为0
  //    - 方法: deposit(double amount) 存款
  //    - 方法: withdraw(double amount) 取款
  //    - Getter: balance (只读)

  // 你的代码写在这里:

}
