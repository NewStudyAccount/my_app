// ═══════════════════════════════════════════════════════════════
// 概念: 函数定义
// ═══════════════════════════════════════════════════════════════
//
// Dart 函数与 Java 类似，但更灵活
// Dart 中一切都是对象，包括函数
//
// ═══════════════════════════════════════════════════════════════

// ─────────────────────────────────────────────────────────
// 1. 基本函数定义
// ─────────────────────────────────────────────────────────
// 与 Java 完全相同

void sayHello() {
  print('Hello!');
}

int add(int a, int b) {
  return a + b;
}

// ─────────────────────────────────────────────────────────
// 2. 箭头函数 (Arrow Function)
// ─────────────────────────────────────────────────────────
// 类似 Java Lambda 表达式
// 只能包含一个表达式

int multiply(int a, int b) => a * b;

// 等价于:
// int multiply(int a, int b) {
//   return a * b;
// }

// ─────────────────────────────────────────────────────────
// 3. 函数作为参数 (高阶函数)
// ─────────────────────────────────────────────────────────
// 类似 Java 的 Function 接口

void executeFunction(Function callback) {
  callback();
}

// 带类型的函数参数
void processNumber(int number, Function(int) processor) {
  processor(number);
}

// ─────────────────────────────────────────────────────────
// 4. 匿名函数 (Lambda)
// ─────────────────────────────────────────────────────────
// 类似 Java Lambda

void demonstrateAnonymous() {
  // 匿名函数
  var greet = (String name) {
    print('Hello, $name!');
  };

  // 箭头形式
  var greetArrow = (String name) => print('Hello, $name!');

  // 调用
  greet('Alice');
  greetArrow('Bob');
}

// ─────────────────────────────────────────────────────────
// 5. 返回多个值 (使用 Record)
// ─────────────────────────────────────────────────────────
// Dart 3.0+ 特性，Java 没有直接对应

(String, int) getPerson() {
  return ('Alice', 25);
}

// 命名 Record
({String name, int age}) getPersonNamed() {
  return (name: 'Alice', age: 25);
}

void main() {
  // ─────────────────────────────────────────────────────────
  // 6. 函数调用示例
  // ─────────────────────────────────────────────────────────

  sayHello();  // 输出: Hello!

  int sum = add(3, 5);
  print('3 + 5 = $sum');  // 输出: 3 + 5 = 8

  int product = multiply(4, 6);
  print('4 × 6 = $product');  // 输出: 4 × 6 = 24

  // 传递函数作为参数
  executeFunction(() => print('Callback executed!'));

  processNumber(42, (n) => print('Processing: $n'));

  // 获取多个返回值
  var (name, age) = getPerson();
  print('Name: $name, Age: $age');

  var person = getPersonNamed();
  print('Name: ${person.name}, Age: ${person.age}');

  // ─────────────────────────────────────────────────────────
  // 练习
  // ─────────────────────────────────────────────────────────
  // 1. 定义一个函数 isEven，接收 int 参数，返回 bool
  // 2. 定义一个箭头函数 square，返回参数的平方
  // 3. 定义一个函数 applyTwice，接收 int 和 Function(int) 参数
  //    将函数应用两次并返回结果

  // 你的代码写在这里:

  bool isEven(int number) {
    return number % 2 == 0;
  }

  int square(int number) => number * number;

  int applyTwice(int number, Function(int) function) {
    return function(function(number));
  }

}
