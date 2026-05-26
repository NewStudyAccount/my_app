// ═══════════════════════════════════════════════════════════════
// 概念: 变量与类型
// ═══════════════════════════════════════════════════════════════
//
// Dart 是强类型语言，但支持类型推断
//
// Java 对比:
//   String name = "hello";      →  String name = "hello";
//   final String name;          →  final String name;
//   var name = "hello";         →  var name = "hello";  (Dart 推断类型)
//
// ═══════════════════════════════════════════════════════════════

void main() {
  // ─────────────────────────────────────────────────────────
  // 1. 类型推断 (var)
  // ─────────────────────────────────────────────────────────
  // Java 10+: var name = "hello";  // 也支持类型推断
  // Dart 同样支持，且是推荐写法

  var name = "hello";      // 推断为 String
  var age = 25;            // 推断为 int
  var price = 9.99;        // 推断为 double
  var isActive = true;     // 推断为 bool

  // 注意: var 一旦推断，类型固定
  // name = 123;  // ❌ 编译错误: 不能将 int 赋值给 String

  // ─────────────────────────────────────────────────────────
  // 2. 显式类型声明
  // ─────────────────────────────────────────────────────────
  // 与 Java 完全相同

  String city = "Beijing";
  int count = 42;
  double score = 95.5;
  bool isReady = false;

  // ─────────────────────────────────────────────────────────
  // 3. final — 运行时常量 (类似 Java final)
  // ─────────────────────────────────────────────────────────
  // final 变量只能赋值一次，赋值后不可修改
  // 与 Java final 关键字行为一致

  final now = DateTime.now();    // 运行时确定，用 var 推断
  final String greeting = "Hi";  // 显式类型也可以

  // now = DateTime.now();  // ❌ 编译错误: final 变量不可重新赋值

  // ─────────────────────────────────────────────────────────
  // 4. const — 编译时常量 (类似 Java static final)
  // ─────────────────────────────────────────────────────────
  // const 必须在编译时就能确定值
  // 比 final 更严格

  const pi = 3.14159;
  const String appName = "MyApp";
  const maxRetries = 3;

  // const now2 = DateTime.now();  // ❌ 编译错误: 不是编译时常量

  // ─────────────────────────────────────────────────────────
  // 5. late — 延迟初始化
  // ─────────────────────────────────────────────────────────
  // Java 没有直接对应的概念
  // 用于: 声明变量但稍后初始化，或延迟计算

  late String description;
  // print(description);  // ❌ 运行时错误: 尚未初始化
  description = "Hello Dart";
  print(description);  // ✅ 正常

  // late 与延迟计算结合:
  late final expensiveValue = _calculateExpensiveValue();

  // ─────────────────────────────────────────────────────────
  // 6. 基本类型一览
  // ─────────────────────────────────────────────────────────
  //
  //   Java          Dart          说明
  //   ─────────────────────────────────────────
  //   int           int           64位整数
  //   long          int           Dart 没有 long
  //   double        double        64位浮点数
  //   float         double        Dart 没有 float
  //   boolean       bool          true/false
  //   String        String        字符串
  //   char          String        Dart 没有 char
  //   Object        Object        所有类的基类
  //   var           var           类型推断

  // ─────────────────────────────────────────────────────────
  // 7. dynamic — 动态类型 (谨慎使用)
  // ─────────────────────────────────────────────────────────
  // 类似 Java 的 Object，但更灵活
  // 编译时不检查类型，运行时才检查

  dynamic anything = "hello";
  anything = 42;        // ✅ 可以
  anything = true;      // ✅ 可以
  // 不推荐: 失去类型安全

  // ─────────────────────────────────────────────────────────
  // 练习: 声明以下变量
  // ─────────────────────────────────────────────────────────
  // 1. 一个名为 "username" 的字符串，值为你的名字
  // 2. 一个名为 "score" 的整数，值为 100
  // 3. 一个名为 "isActive" 的布尔值，值为 true
  // 4. 一个名为 "maxScore" 的编译时常量，值为 100
  // 5. 一个名为 "currentUser" 的 final 变量，值为 "Admin"

  // 你的代码写在这里:
  //var 自动推断类型
  var username = "qianjj";
  int score1 = 100;
  bool isActive1 = true;
  //const 编译时，final 运行时
  const maxScore = 100;
  final currentUser = "Admin";

}

String _calculateExpensiveValue() {
  // 模拟耗时计算
  return "computed value";
}
