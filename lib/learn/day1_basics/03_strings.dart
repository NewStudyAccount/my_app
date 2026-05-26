// ═══════════════════════════════════════════════════════════════
// 概念: 字符串操作
// ═══════════════════════════════════════════════════════════════
//
// Dart 字符串与 Java 类似，但有更多便利语法
//
// ═══════════════════════════════════════════════════════════════

void main() {
  // ─────────────────────────────────────────────────────────
  // 1. 字符串字面量
  // ─────────────────────────────────────────────────────────

  String single = 'Hello';      // 单引号
  String double = "World";      // 双引号
  // 两者完全等价，推荐单引号 (除非包含单引号)

  String withQuote = "It's fine";  // 包含单引号用双引号
  String withDouble = 'He said "hi"';  // 包含双引号用单引号

  // ─────────────────────────────────────────────────────────
  // 2. 字符串插值 ($)
  // ─────────────────────────────────────────────────────────
  // 类似 Java 的 String.format()，但更简洁

  String name = "Alice";
  int age = 25;

  // 简单变量插值
  String greeting = "Hello, $name";  // "Hello, Alice"

  // 表达式插值 (用 {} 包裹)
  String info = "Age next year: ${age + 1}";  // "Age next year: 26"

  // 对比 Java:
  // String greeting = String.format("Hello, %s", name);
  // String greeting = "Hello, " + name;

  // ─────────────────────────────────────────────────────────
  // 3. 多行字符串 (""")
  // ─────────────────────────────────────────────────────────

  String multiLine = '''
  This is
  a multi-line
  string
  ''';

  String multiLine2 = """
  Another
  multi-line
  string
  """;

  // ─────────────────────────────────────────────────────────
  // 4. 原始字符串 (r)
  // ─────────────────────────────────────────────────────────
  // 不处理转义字符

  String normal = "Hello\nWorld";  // 有换行
  String raw = r"Hello\nWorld";    // 字面量 \n，无换行

  // 常用于正则表达式
  String pattern = r"\d+";  // 匹配数字

  // ─────────────────────────────────────────────────────────
  // 5. 常用字符串方法
  // ─────────────────────────────────────────────────────────

  String text = "Hello, World!";

  text.length;           // 13
  text.toUpperCase();    // "HELLO, WORLD!"
  text.toLowerCase();    // "hello, world!"
  text.trim();           // 去除首尾空格
  text.contains("World"); // true
  text.startsWith("Hello"); // true
  text.endsWith("!");     // true
  text.indexOf("World");  // 7
  text.substring(7, 12);  // "World"
  text.replaceAll("World", "Dart"); // "Hello, Dart!"
  text.split(", ");       // ["Hello", "World!"]

  // ─────────────────────────────────────────────────────────
  // 6. 字符串比较
  // ─────────────────────────────────────────────────────────

  String a = "hello";
  String b = "hello";

  a == b;          // true (值比较，与 Java 不同！)
  // Java: a.equals(b)
  // Dart: a == b  (自动调用 equals)

  identical(a, b); // false (引用比较)

  // ─────────────────────────────────────────────────────────
  // 7. 缓冲区 (StringBuffer)
  // ─────────────────────────────────────────────────────────
  // 类似 Java 的 StringBuilder

  StringBuffer buffer = StringBuffer();
  buffer.write("Hello");
  buffer.write(" ");
  buffer.write("World");
  String result = buffer.toString();  // "Hello World"

  // ─────────────────────────────────────────────────────────
  // 练习
  // ─────────────────────────────────────────────────────────
  // 1. 使用字符串插值，创建一个自我介绍:
  //    "我叫[名字]，今年[年龄]岁"
  //
  // 2. 将字符串 "hello world" 转换为 "Hello World"
  //    (提示: split + toUpperCase + join)
  //
  // 3. 检查一个字符串是否包含数字
  //    (提示: contains + RegExp 或 any)

  // 你的代码写在这里:
  String? userName = "Alice";
  int? userAge = 25;
  String? selfIntro = "我叫${userName},今年${userAge}岁";

  String? hello = "hello world";
  hello.toUpperCase();

  String? checkNum = "hello123";
  checkNum.contains(RegExp(r'\d'));

}
