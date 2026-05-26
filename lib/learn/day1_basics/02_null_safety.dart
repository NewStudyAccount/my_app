// ═══════════════════════════════════════════════════════════════
// 概念: 空安全 (Null Safety)
// ═══════════════════════════════════════════════════════════════
//
// Java: 运行时空指针 (NullPointerException)
// Dart: 编译期空安全 (编译时就阻止空指针)
//
// 这是 Dart 2.12+ 的核心特性，非常重要！
//
// ═══════════════════════════════════════════════════════════════

void main() {
  // ─────────────────────────────────────────────────────────
  // 1. 非空类型 (默认)
  // ─────────────────────────────────────────────────────────
  // 默认情况下，变量不能为 null

  String name = "hello";
  // name = null;  // ❌ 编译错误: 非空类型不能赋值 null

  int age = 25;
  // age = null;   // ❌ 编译错误

  // ─────────────────────────────────────────────────────────
  // 2. 可空类型 (?)
  // ─────────────────────────────────────────────────────────
  // 在类型后加 ? 表示可以为 null

  String? nullableName = "hello";
  nullableName = null;  // ✅ 可以

  int? nullableAge = 25;
  nullableAge = null;   // ✅ 可以

  // ─────────────────────────────────────────────────────────
  // 3. 空安全操作符
  // ─────────────────────────────────────────────────────────

  String? name2 = null;

  // ?.  — 安全调用 (如果为 null，返回 null)
  int? length = name2?.length;  // length 为 null
  // 等价于:
  // if (name2 != null) length = name2.length;

  // ??  — 空合并 (如果为 null，使用默认值)
  String displayName = name2 ?? "Guest";  // "Guest"
  // 等价于:
  // String displayName = name2 != null ? name2 : "Guest";

  // !   — 非空断言 (你保证不为 null，否则运行时异常)
  // String forcedName = name2!;  // ❌ 运行时异常: 名称不能为空

  // ─────────────────────────────────────────────────────────
  // 4. 类型提升 (Type Promotion)
  // ─────────────────────────────────────────────────────────
  // Dart 编译器能识别 null 检查，自动提升类型

  String? nullable = "hello";

  if (nullable != null) {
    // 编译器知道这里 nullable 一定不是 null
    print(nullable.length);  // ✅ 直接访问，不需要 ! 或 ?.
  }

  // ─────────────────────────────────────────────────────────
  // 5. required 关键字
  // ─────────────────────────────────────────────────────────
  // 用于命名参数，表示必须提供

  // 函数定义示例 (会在 Day 2 详细讲)
  // void createUser({required String name, int? age}) { ... }
  // createUser(name: "Alice");        // ✅
  // createUser(name: "Alice", age: 25); // ✅
  // createUser(age: 25);              // ❌ 缺少 required 参数

  // ─────────────────────────────────────────────────────────
  // 练习
  // ─────────────────────────────────────────────────────────
  // 1. 声明一个可空的 String? 变量，赋值为 null
  // 2. 使用 ?? 操作符，当为 null 时显示 "Unknown"
  // 3. 声明一个 int? 变量，使用 ?. 安全调用 toString()

  // 你的代码写在这里:
  String? canNullName = null;
  String displaycanNullName = canNullName ?? "Unknown";

  //?. 安全调用操作符 如果为null，则返回null，否则返回对应的字符串值
  int? canNullInt = null;
  String? canNullIntToString = canNullInt?.toString();



}
