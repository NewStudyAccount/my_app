// ═══════════════════════════════════════════════════════════════
// 概念: 命名参数 & 可选参数
// ═══════════════════════════════════════════════════════════════
//
// Java: 方法重载 (method overloading)
// Dart: 命名参数 + 可选参数 (更灵活)
//
// Flutter Widget 大量使用命名参数！
//
// ═══════════════════════════════════════════════════════════════

// ─────────────────────────────────────────────────────────
// 1. 位置参数 (Positional Parameters)
// ─────────────────────────────────────────────────────────
// 与 Java 相同，按顺序传递

int add(int a, int b) {
  return a + b;
}

// ─────────────────────────────────────────────────────────
// 2. 命名参数 (Named Parameters)
// ─────────────────────────────────────────────────────────
// 用 {} 包裹，调用时指定参数名
// Java 没有这个特性

void createUser({
  required String name,  // required: 必须提供
  int age = 0,           // 默认值: 可选
  String? email,         // 可空: 可选
}) {
  print('Name: $name, Age: $age, Email: $email');
}

// 调用方式:
// createUser(name: 'Alice', age: 25, email: 'alice@example.com');
// createUser(name: 'Bob');  // age 使用默认值 0

// ─────────────────────────────────────────────────────────
// 3. 可选位置参数 (Optional Positional Parameters)
// ─────────────────────────────────────────────────────────
// 用 [] 包裹，可选的

String greet(String name, [String greeting = 'Hello']) {
  return '$greeting, $name!';
}

// 调用方式:
// greet('Alice');           // "Hello, Alice!"
// greet('Alice', 'Hi');    // "Hi, Alice!"

// ─────────────────────────────────────────────────────────
// 4. 混合使用
// ─────────────────────────────────────────────────────────
// 位置参数 + 命名参数

void sendMessage(
  String to,           // 必需的位置参数
  String message,      // 必需的位置参数
  {
  bool urgent = false, // 可选的命名参数
  String? cc,          // 可选的命名参数
}) {
  print('To: $to');
  print('Message: $message');
  print('Urgent: $urgent');
  print('CC: $cc');
}

// ─────────────────────────────────────────────────────────
// 5. required 关键字
// ─────────────────────────────────────────────────────────
// 强制要求提供命名参数

void createOrder({
  required String product,
  required int quantity,
  double discount = 0.0,
}) {
  print('Product: $product');
  print('Quantity: $quantity');
  print('Discount: $discount');
}

// createOrder(product: 'Book', quantity: 3);  // ✅
// createOrder(quantity: 3);  // ❌ 编译错误: 缺少 product

// ─────────────────────────────────────────────────────────
// 6. 参数默认值
// ─────────────────────────────────────────────────────────

void configure({
  String theme = 'light',
  double fontSize = 14.0,
  bool showHeader = true,
}) {
  print('Theme: $theme');
  print('Font size: $fontSize');
  print('Show header: $showHeader');
}

void main() {
  // ─────────────────────────────────────────────────────────
  // 7. 调用示例
  // ─────────────────────────────────────────────────────────

  // 位置参数
  print(add(3, 5));

  // 命名参数
  createUser(name: 'Alice', age: 25, email: 'alice@example.com');
  createUser(name: 'Bob');  // age 使用默认值

  // 可选位置参数
  print(greet('Alice'));
  print(greet('Alice', 'Hi'));

  // 混合参数
  sendMessage('Bob', 'Hello!', urgent: true, cc: 'Alice');

  // required 参数
  createOrder(product: 'Book', quantity: 3);
  createOrder(product: 'Pen', quantity: 10, discount: 0.1);

  // 默认值
  configure();
  configure(theme: 'dark', fontSize: 16.0);

  // ─────────────────────────────────────────────────────────
  // 练习
  // ─────────────────────────────────────────────────────────
  // 1. 定义一个函数 buildProfile，使用命名参数:
  //    - required: name (String)
  //    - required: age (int)
  //    - 可选: email (String?)
  //    - 可选: isActive (bool, 默认 true)
  //
  // 2. 定义一个函数 calculateArea，计算矩形面积:
  //    - 位置参数: width, height
  //    - 可选命名参数: unit (String, 默认 "px")
  //
  // 3. 定义一个函数 createButton，使用命名参数:
  //    - required: text (String)
  //    - 可选: color (String, 默认 "blue")
  //    - 可选: disabled (bool, 默认 false)

  // 你的代码写在这里:

  void buildProfile({
    required String name,
    required int age,
    String? email,
    bool isActive = true,
  }){
    print('Name: $name , Age: $age, Email: $email, IsActive: $isActive');

  }

  void calculateArea(double width, double height, {String unit = 'px'}){
    print('Area: ${width * height} $unit');
  }
  void createButton({
    required String text,
    String color = 'blue',
    bool disabled = false,
  }){
    print('Text: $text, Color: $color, Disabled: $disabled');
  }

  buildProfile(name: 'Alice', age: 25, email: 'alice@example.com');

  calculateArea(4,6,unit:'cm');
  calculateArea(4,6);

}
